package com.deu.kickboard.controller;

import com.deu.kickboard.domain.ConcurrencyTestResult;
import com.deu.kickboard.domain.Member;
import com.deu.kickboard.domain.ReturnForm;
import com.deu.kickboard.domain.ReturnFormData;
import com.deu.kickboard.domain.ReturnResult;
import com.deu.kickboard.exception.BusinessException;
import com.deu.kickboard.exception.DataAccessJdbcException;
import com.deu.kickboard.service.KickboardService;
import com.deu.kickboard.service.RentalService;
import jakarta.servlet.http.HttpSession;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import java.util.List;

@Controller
public class RentalController {
    private static final String RENTALS_REDIRECT = "redirect:/rentals";
    private static final String RESULT_REDIRECT = "redirect:/rentals/{rentalId}/result";

    private final RentalService rentalService;
    private final KickboardService kickboardService;

    public RentalController(RentalService rentalService, KickboardService kickboardService) {
        this.rentalService = rentalService;
        this.kickboardService = kickboardService;
    }

    @GetMapping("/rentals")
    public String myRentals(@RequestParam(required = false) String memberId, HttpSession session, Model model) {
        String activeMemberId = MemberSessionHelper.resolve(session, memberId);
        model.addAttribute("rentals", rentalService.getMemberRentals(activeMemberId));
        populateHeader(model, session);
        return "rentals/list";
    }

    @PostMapping("/rentals")
    public String rentKickboard(@RequestParam String deviceId, @RequestParam(required = false) String memberId,
                                HttpSession session, RedirectAttributes flash) {
        String activeMemberId = MemberSessionHelper.resolve(session, memberId);
        try {
            long rentalId = rentalService.rentKickboard(activeMemberId, deviceId);
            flash.addFlashAttribute("successMessage", "대여 완료 (대여번호 #" + rentalId
                    + ") · TRG_START_RENTAL 트리거로 기기상태가 '대여중'으로 변경되었습니다.");
            flash.addAttribute("memberId", activeMemberId);
            return RENTALS_REDIRECT;
        } catch (BusinessException | DataAccessJdbcException exception) {
            flash.addFlashAttribute("errorMessage", exception.getMessage());
            return "redirect:/kickboards";
        }
    }

    @GetMapping("/rentals/{rentalId}/return")
    public String returnForm(@PathVariable long rentalId, HttpSession session, Model model) {
        ReturnFormData data = rentalService.getReturnFormData(rentalId);
        if (!model.containsAttribute("returnForm")) {
            ReturnForm form = new ReturnForm();
            form.setEndLat(data.getRental().getStartLat());
            form.setEndLng(data.getRental().getStartLng());
            model.addAttribute("returnForm", form);
        }
        model.addAttribute("rental", data.getRental());
        model.addAttribute("zones", data.getZones());
        populateHeader(model, session);
        return "rentals/return-form";
    }

    @PostMapping("/rentals/{rentalId}/return")
    public String returnKickboard(@PathVariable long rentalId, @ModelAttribute ReturnForm returnForm,
                                  BindingResult binding, RedirectAttributes flash) {
        flash.addAttribute("rentalId", rentalId);
        try {
            if (binding.hasErrors()) {
                throw new BusinessException("종료 위도와 경도를 숫자로 입력해 주세요.");
            }
            rentalService.returnKickboard(rentalId, returnForm);
            flash.addFlashAttribute("successMessage", "반납이 완료되었습니다.");
            return RESULT_REDIRECT;
        } catch (BusinessException | DataAccessJdbcException exception) {
            flash.addFlashAttribute("errorMessage", exception.getMessage());
            flash.addFlashAttribute("returnForm", returnForm);
            return "redirect:/rentals/{rentalId}/return";
        }
    }

    @GetMapping("/rentals/{rentalId}/result")
    public String returnResult(@PathVariable long rentalId, HttpSession session, Model model) {
        ReturnResult result = rentalService.getReturnResult(rentalId);
        if (result.getEndTime() == null) {
            throw new BusinessException("반납을 완료하면 결과를 확인할 수 있습니다.");
        }
        model.addAttribute("result", result);
        populateHeader(model, session);
        return "rentals/return-result";
    }

    @PostMapping("/payments/{paymentId}/pay")
    public String completePayment(@PathVariable long paymentId,
                                  @RequestParam(defaultValue = "신용카드") String paymentMethod,
                                  @RequestParam(required = false) Long rentalId,
                                  @RequestParam(required = false) String returnTo, RedirectAttributes flash) {
        try {
            rentalService.completePayment(paymentId, paymentMethod);
            flash.addFlashAttribute("successMessage", "이용요금 결제를 완료했습니다.");
        } catch (BusinessException | DataAccessJdbcException exception) {
            flash.addFlashAttribute("errorMessage", exception.getMessage());
        }
        return paymentRedirect(rentalId, returnTo, flash);
    }

    @PostMapping("/fines/{fineId}/pay")
    public String payFine(@PathVariable long fineId, @RequestParam(required = false) Long rentalId,
                          @RequestParam(required = false) String returnTo, RedirectAttributes flash) {
        try {
            rentalService.payFine(fineId);
            flash.addFlashAttribute("successMessage", "벌금 납부를 완료했습니다.");
        } catch (BusinessException | DataAccessJdbcException exception) {
            flash.addFlashAttribute("errorMessage", exception.getMessage());
        }
        return paymentRedirect(rentalId, returnTo, flash);
    }

    @GetMapping("/rentals/concurrency")
    public String concurrencyPage(HttpSession session, Model model) {
        model.addAttribute("kickboards", kickboardService.getAvailableKickboards(null, null));
        List<Member> members = populateHeader(model, session);
        String firstMember = MemberSessionHelper.resolve(session, null);
        model.addAttribute("member1", firstMember);
        model.addAttribute("member2", members.stream().map(Member::getMemberId)
                .filter(memberId -> !memberId.equals(firstMember)).findFirst().orElse(null));
        return "rentals/concurrency";
    }

    @PostMapping("/rentals/concurrency")
    public String runConcurrencyTest(@RequestParam String deviceId, @RequestParam String member1,
                                     @RequestParam String member2, HttpSession session, Model model,
                                     RedirectAttributes flash) {
        ConcurrencyTestResult result;
        try {
            result = rentalService.simulateConcurrentRental(deviceId, member1, member2);
        } catch (BusinessException | DataAccessJdbcException exception) {
            flash.addFlashAttribute("errorMessage", exception.getMessage());
            return "redirect:/rentals/concurrency";
        }

        model.addAttribute("testResult", result);
        model.addAttribute("kickboards", kickboardService.getAvailableKickboards(null, null));
        model.addAttribute("member1", member1);
        model.addAttribute("member2", member2);
        populateHeader(model, session);
        return "rentals/concurrency";
    }

    private List<Member> populateHeader(Model model, HttpSession session) {
        List<Member> members = rentalService.getAllMembers();
        MemberSessionHelper.populateHeader(model, session, members);
        return members;
    }

    private static String paymentRedirect(Long rentalId, String returnTo, RedirectAttributes flash) {
        if ("result".equals(returnTo) && rentalId != null) {
            flash.addAttribute("rentalId", rentalId);
            return RESULT_REDIRECT;
        }
        return RENTALS_REDIRECT;
    }
}
