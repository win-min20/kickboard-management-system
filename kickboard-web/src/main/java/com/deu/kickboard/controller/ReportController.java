package com.deu.kickboard.controller;

import com.deu.kickboard.domain.ReportForm;
import com.deu.kickboard.exception.BusinessException;
import com.deu.kickboard.exception.DataAccessJdbcException;
import com.deu.kickboard.service.ReportService;
import jakarta.servlet.http.HttpSession;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import java.util.List;

@Controller
public class ReportController {
    private static final String REPORTS_REDIRECT = "redirect:/reports";

    private final ReportService reportService;

    public ReportController(ReportService reportService) {
        this.reportService = reportService;
    }

    @GetMapping("/reports")
    public String listReports(@RequestParam(required = false) String status,
                              @RequestParam(required = false) String keyword, HttpSession session, Model model) {
        model.addAttribute("reports", reportService.getReports(status, keyword));
        model.addAttribute("kickboards", reportService.getAllKickboards());
        model.addAttribute("reportStatuses", List.of("접수", "처리중", "완료"));
        model.addAttribute("status", status);
        model.addAttribute("keyword", keyword);
        if (!model.containsAttribute("reportForm")) {
            model.addAttribute("reportForm", new ReportForm());
        }
        MemberSessionHelper.populateHeader(model, session, reportService.getAllMembers());
        return "reports/list";
    }

    @PostMapping("/reports")
    public String createReport(@ModelAttribute ReportForm reportForm, RedirectAttributes flash) {
        try {
            long reportId = reportService.registerReport(reportForm);
            flash.addFlashAttribute("successMessage", "신고 #" + reportId + "을 등록했습니다.");
        } catch (BusinessException | DataAccessJdbcException exception) {
            flash.addFlashAttribute("errorMessage", exception.getMessage());
            flash.addFlashAttribute("reportForm", reportForm);
        }
        return REPORTS_REDIRECT;
    }

    @PostMapping("/reports/{reportId}/status")
    public String updateStatus(@PathVariable long reportId, @RequestParam String status, RedirectAttributes flash) {
        try {
            reportService.changeReportStatus(reportId, status);
            flash.addFlashAttribute("successMessage", "신고 처리상태를 변경했습니다.");
        } catch (BusinessException | DataAccessJdbcException exception) {
            flash.addFlashAttribute("errorMessage", exception.getMessage());
        }
        return REPORTS_REDIRECT;
    }

    @PostMapping("/reports/{reportId}/delete")
    public String deleteReport(@PathVariable long reportId, RedirectAttributes flash) {
        try {
            reportService.removeReport(reportId);
            flash.addFlashAttribute("successMessage", "신고 및 첨부사진이 JDBC 트랜잭션으로 삭제되었습니다.");
        } catch (BusinessException | DataAccessJdbcException exception) {
            flash.addFlashAttribute("errorMessage", exception.getMessage());
        }
        return REPORTS_REDIRECT;
    }
}
