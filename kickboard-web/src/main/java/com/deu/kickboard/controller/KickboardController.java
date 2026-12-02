package com.deu.kickboard.controller;

import com.deu.kickboard.domain.Kickboard;
import com.deu.kickboard.domain.KickboardForm;
import com.deu.kickboard.exception.BusinessException;
import com.deu.kickboard.exception.DataAccessJdbcException;
import com.deu.kickboard.service.KickboardService;
import jakarta.servlet.http.HttpSession;
import org.springframework.format.Formatter;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.WebDataBinder;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.InitBinder;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import java.net.URI;
import java.time.LocalDate;
import java.time.format.DateTimeFormatter;
import java.util.Arrays;
import java.util.List;
import java.util.Locale;

@Controller
public class KickboardController {
    private static final String MANAGE_REDIRECT = "redirect:/kickboards/manage";
    private static final List<String> STATUSES = List.of("대여가능", "대여중", "정비중", "고장");

    private final KickboardService kickboardService;

    public KickboardController(KickboardService kickboardService) {
        this.kickboardService = kickboardService;
    }

    @InitBinder("kickboardForm")
    public void bindManufactureDate(WebDataBinder binder) {
        binder.addCustomFormatter(new Formatter<LocalDate>() {
            @Override
            public LocalDate parse(String text, Locale locale) {
                return LocalDate.parse(text, DateTimeFormatter.ISO_LOCAL_DATE);
            }

            @Override
            public String print(LocalDate date, Locale locale) {
                return DateTimeFormatter.ISO_LOCAL_DATE.format(date);
            }
        }, "manufactureDate");
    }

    @GetMapping("/")
    public String home() {
        return "redirect:/kickboards";
    }

    @PostMapping("/session/member")
    public String changeMember(@RequestParam String memberId,
                               @RequestParam(required = false) String redirectUrl, HttpSession session) {
        MemberSessionHelper.resolve(session, memberId);
        return "redirect:" + internalPath(redirectUrl);
    }

    @GetMapping("/kickboards")
    public String listAvailable(@RequestParam(required = false) String keyword,
                                @RequestParam(required = false) Integer minBattery,
                                @RequestParam(required = false) String memberId, HttpSession session, Model model) {
        MemberSessionHelper.resolve(session, memberId);
        model.addAttribute("kickboards", kickboardService.getAvailableKickboards(keyword, minBattery));
        model.addAttribute("keyword", keyword);
        model.addAttribute("minBattery", minBattery);
        MemberSessionHelper.populateHeader(model, session, kickboardService.getAllMembers());
        return "kickboards/list";
    }

    @GetMapping("/kickboards/manage")
    public String manageKickboards(@RequestParam(required = false) String status,
                                   @RequestParam(required = false) String keyword, HttpSession session, Model model) {
        model.addAttribute("kickboards", kickboardService.searchKickboards(status, keyword));
        model.addAttribute("status", status);
        model.addAttribute("keyword", keyword);
        if (!model.containsAttribute("kickboardForm")) {
            model.addAttribute("kickboardForm", new KickboardForm());
        }
        model.addAttribute("kickboardStatuses", STATUSES);
        MemberSessionHelper.populateHeader(model, session, kickboardService.getAllMembers());
        return "kickboards/manage";
    }

    @PostMapping("/kickboards")
    public String createKickboard(@ModelAttribute KickboardForm kickboardForm, BindingResult binding,
                                  RedirectAttributes flash) {
        try {
            checkForm(binding);
            kickboardService.registerKickboard(kickboardForm);
            flash.addFlashAttribute("successMessage", "킥보드를 등록했습니다.");
        } catch (BusinessException | DataAccessJdbcException exception) {
            flash.addFlashAttribute("errorMessage", exception.getMessage());
            flash.addFlashAttribute("kickboardForm", kickboardForm);
        }
        return MANAGE_REDIRECT;
    }

    @GetMapping("/kickboards/{deviceId}/edit")
    public String editForm(@PathVariable String deviceId, HttpSession session, Model model) {
        Kickboard kickboard = kickboardService.getKickboard(deviceId);
        if (!model.containsAttribute("kickboardForm")) {
            KickboardForm form = new KickboardForm();
            form.setDeviceId(kickboard.getDeviceId());
            form.setModelName(kickboard.getModelName());
            form.setManufactureDate(kickboard.getManufactureDate());
            form.setCumulativeDistance(kickboard.getCumulativeDistance());
            form.setBatteryLevel(kickboard.getBatteryLevel());
            form.setLatitude(kickboard.getLatitude());
            form.setLongitude(kickboard.getLongitude());
            form.setStatus(kickboard.getStatus());
            model.addAttribute("kickboardForm", form);
        }
        model.addAttribute("deviceId", kickboard.getDeviceId());
        model.addAttribute("kickboardStatuses", STATUSES);
        MemberSessionHelper.populateHeader(model, session, kickboardService.getAllMembers());
        return "kickboards/edit";
    }

    @PostMapping("/kickboards/{deviceId}/edit")
    public String updateKickboard(@PathVariable String deviceId, @ModelAttribute KickboardForm kickboardForm,
                                  BindingResult binding, RedirectAttributes flash) {
        try {
            checkForm(binding);
            kickboardService.modifyKickboard(deviceId, kickboardForm);
            flash.addFlashAttribute("successMessage", "킥보드 정보를 수정했습니다.");
            return MANAGE_REDIRECT;
        } catch (BusinessException | DataAccessJdbcException exception) {
            flash.addFlashAttribute("errorMessage", exception.getMessage());
            flash.addFlashAttribute("kickboardForm", kickboardForm);
            flash.addAttribute("deviceId", deviceId);
            return "redirect:/kickboards/{deviceId}/edit";
        }
    }

    @PostMapping("/kickboards/{deviceId}/delete")
    public String deleteKickboard(@PathVariable String deviceId, RedirectAttributes flash) {
        try {
            kickboardService.removeKickboard(deviceId);
            flash.addFlashAttribute("successMessage", "킥보드를 삭제했습니다.");
        } catch (BusinessException | DataAccessJdbcException exception) {
            flash.addFlashAttribute("errorMessage", exception.getMessage());
        }
        return MANAGE_REDIRECT;
    }

    private static void checkForm(BindingResult binding) {
        if (binding.hasErrors()) {
            throw new BusinessException("날짜, 배터리, 주행거리 및 좌표의 입력 형식을 확인해 주세요.");
        }
    }

    private static String internalPath(String redirectUrl) {
        if (redirectUrl == null || !redirectUrl.startsWith("/") || redirectUrl.startsWith("//")) {
            return "/kickboards";
        }
        try {
            URI uri = URI.create(redirectUrl);
            String path = uri.getPath();
            if (path.startsWith("//") || path.indexOf('\\') >= 0 || path.indexOf(';') >= 0
                    || path.chars().anyMatch(Character::isISOControl)
                    || Arrays.stream(path.split("/")).anyMatch(segment -> segment.equals(".") || segment.equals(".."))) {
                return "/kickboards";
            }
            return uri.toASCIIString();
        } catch (IllegalArgumentException exception) {
            return "/kickboards";
        }
    }
}
