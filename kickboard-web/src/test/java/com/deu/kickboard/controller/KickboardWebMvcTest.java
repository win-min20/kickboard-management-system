package com.deu.kickboard.controller;

import com.deu.kickboard.domain.ConcurrencyTestResult;
import com.deu.kickboard.domain.ConcurrencyTestResult.AttemptResult;
import com.deu.kickboard.domain.KickboardForm;
import com.deu.kickboard.domain.NoParkingZone;
import com.deu.kickboard.domain.RentalHistoryItem;
import com.deu.kickboard.domain.ReportForm;
import com.deu.kickboard.domain.ReturnForm;
import com.deu.kickboard.domain.ReturnFormData;
import com.deu.kickboard.domain.ReturnResult;
import com.deu.kickboard.exception.BusinessException;
import com.deu.kickboard.service.KickboardService;
import com.deu.kickboard.service.RentalService;
import com.deu.kickboard.service.ReportService;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.autoconfigure.web.servlet.WebMvcTest;
import org.springframework.test.context.bean.override.mockito.MockitoBean;
import org.springframework.test.web.servlet.MockMvc;

import java.time.LocalDate;
import java.time.LocalDateTime;
import java.util.List;

import static org.assertj.core.api.Assertions.assertThat;
import static org.hamcrest.Matchers.containsString;
import static org.mockito.ArgumentMatchers.any;
import static org.mockito.ArgumentMatchers.eq;
import static org.mockito.Mockito.assertArg;
import static org.mockito.Mockito.doThrow;
import static org.mockito.Mockito.verify;
import static org.mockito.Mockito.when;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.get;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.post;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.flash;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.model;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.redirectedUrl;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.status;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.view;

@WebMvcTest(controllers = {KickboardController.class, RentalController.class, ReportController.class})
class KickboardWebMvcTest {
    private static final String DEVICE_ID = "KB-TST-01";
    private static final long RENTAL_ID = 42L;
    private static final long REPORT_ID = 17L;
    private static final LocalDateTime START_TIME = LocalDateTime.of(2026, 5, 20, 10, 0);

    @Autowired
    private MockMvc mockMvc;

    @MockitoBean
    private KickboardService kickboardService;

    @MockitoBean
    private RentalService rentalService;

    @MockitoBean
    private ReportService reportService;

    @Test
    void homeRedirectsToKickboards() throws Exception {
        mockMvc.perform(get("/"))
                .andExpect(status().isFound())
                .andExpect(redirectedUrl("/kickboards"));
    }

    @Test
    void listsAvailableKickboards() throws Exception {
        mockMvc.perform(get("/kickboards").param("keyword", "KB").param("minBattery", "50"))
                .andExpect(status().isOk())
                .andExpect(view().name("kickboards/list"))
                .andExpect(model().attributeExists("kickboards"));

        verify(kickboardService).getAvailableKickboards("KB", 50);
    }

    @Test
    void rentsKickboardAndRedirectsToMemberRentals() throws Exception {
        when(rentalService.rentKickboard("user01", DEVICE_ID)).thenReturn(RENTAL_ID);

        mockMvc.perform(post("/rentals").param("memberId", "user01").param("deviceId", DEVICE_ID))
                .andExpect(status().isFound())
                .andExpect(redirectedUrl("/rentals?memberId=user01"))
                .andExpect(flash().attribute("successMessage", containsString("#" + RENTAL_ID)));

        verify(rentalService).rentKickboard("user01", DEVICE_ID);
    }

    @Test
    void showsReturnFormWithRentalAndZones() throws Exception {
        RentalHistoryItem rental = new RentalHistoryItem(RENTAL_ID, "user01", DEVICE_ID, START_TIME, null,
                35.15, 129.06, null, null, 0, null, null, null, null, null, null, null, null);
        List<NoParkingZone> zones = List.of(new NoParkingZone("ZONE03", "부산 서면교차로 횡단보도",
                35.1585, 129.062, 10, "최상", 15000));
        when(rentalService.getReturnFormData(RENTAL_ID)).thenReturn(new ReturnFormData(rental, zones));

        mockMvc.perform(get("/rentals/{id}/return", RENTAL_ID))
                .andExpect(status().isOk())
                .andExpect(view().name("rentals/return-form"))
                .andExpect(model().attribute("rental", rental))
                .andExpect(model().attribute("zones", zones));
    }

    @Test
    void returnsKickboardAndRedirectsToResult() throws Exception {
        mockMvc.perform(post("/rentals/{id}/return", RENTAL_ID)
                        .param("endLat", "35.1585").param("endLng", "129.062").param("zoneId", "ZONE03"))
                .andExpect(status().isFound())
                .andExpect(redirectedUrl("/rentals/" + RENTAL_ID + "/result"))
                .andExpect(flash().attributeExists("successMessage"));

        verify(rentalService).returnKickboard(eq(RENTAL_ID), assertArg((ReturnForm form) -> {
            assertThat(form.getEndLat()).isEqualTo(35.1585);
            assertThat(form.getEndLng()).isEqualTo(129.062);
            assertThat(form.getZoneId()).isEqualTo("ZONE03");
        }));
    }

    @Test
    void showsReturnResult() throws Exception {
        ReturnResult result = new ReturnResult(RENTAL_ID, "user01", DEVICE_ID, START_TIME,
                START_TIME.plusMinutes(2), 35.1585, 129.062, 35L, 1300L, "결제대기",
                null, null, null, null, null);
        when(rentalService.getReturnResult(RENTAL_ID)).thenReturn(result);

        mockMvc.perform(get("/rentals/{id}/result", RENTAL_ID))
                .andExpect(status().isOk())
                .andExpect(view().name("rentals/return-result"))
                .andExpect(model().attribute("result", result));
    }

    @Test
    void showsKickboardManagement() throws Exception {
        mockMvc.perform(get("/kickboards/manage").param("status", "대여가능").param("keyword", "KB"))
                .andExpect(status().isOk())
                .andExpect(view().name("kickboards/manage"))
                .andExpect(model().attributeExists("kickboards", "kickboardForm", "kickboardStatuses"));

        verify(kickboardService).searchKickboards("대여가능", "KB");
    }

    @Test
    void registersKickboard() throws Exception {
        mockMvc.perform(post("/kickboards")
                        .param("deviceId", DEVICE_ID).param("modelName", "테스트 모델")
                        .param("manufactureDate", "2026-05-20").param("cumulativeDistance", "12.5")
                        .param("batteryLevel", "80").param("latitude", "35.15").param("longitude", "129.06")
                        .param("status", "대여가능"))
                .andExpect(status().isFound())
                .andExpect(redirectedUrl("/kickboards/manage"))
                .andExpect(flash().attributeExists("successMessage"));

        verify(kickboardService).registerKickboard(assertArg((KickboardForm form) -> {
            assertThat(form.getDeviceId()).isEqualTo(DEVICE_ID);
            assertThat(form.getModelName()).isEqualTo("테스트 모델");
            assertThat(form.getManufactureDate()).isEqualTo(LocalDate.of(2026, 5, 20));
            assertThat(form.getCumulativeDistance()).isEqualTo(12.5);
            assertThat(form.getBatteryLevel()).isEqualTo(80);
            assertThat(form.getLatitude()).isEqualTo(35.15);
            assertThat(form.getLongitude()).isEqualTo(129.06);
            assertThat(form.getStatus()).isEqualTo("대여가능");
        }));
    }

    @Test
    void deletesKickboard() throws Exception {
        mockMvc.perform(post("/kickboards/{id}/delete", DEVICE_ID))
                .andExpect(status().isFound())
                .andExpect(redirectedUrl("/kickboards/manage"))
                .andExpect(flash().attributeExists("successMessage"));

        verify(kickboardService).removeKickboard(DEVICE_ID);
    }

    @Test
    void flashesBusinessErrorWhenKickboardDeleteIsBlocked() throws Exception {
        String message = "대여이력에서 참조 중인 킥보드는 삭제할 수 없습니다.";
        doThrow(new BusinessException(message)).when(kickboardService).removeKickboard("KB-001");

        mockMvc.perform(post("/kickboards/{id}/delete", "KB-001"))
                .andExpect(status().isFound())
                .andExpect(redirectedUrl("/kickboards/manage"))
                .andExpect(flash().attribute("errorMessage", message));

        verify(kickboardService).removeKickboard("KB-001");
    }

    @Test
    void listsReports() throws Exception {
        mockMvc.perform(get("/reports").param("status", "처리중").param("keyword", "주차"))
                .andExpect(status().isOk())
                .andExpect(view().name("reports/list"))
                .andExpect(model().attributeExists("reports", "reportForm"));

        verify(reportService).getReports("처리중", "주차");
    }

    @Test
    void registersReport() throws Exception {
        when(reportService.registerReport(any(ReportForm.class))).thenReturn(REPORT_ID);

        mockMvc.perform(post("/reports").param("memberId", "user01").param("deviceId", DEVICE_ID)
                        .param("reportType", "불법주차").param("content", "횡단보도에 주차되어 있습니다."))
                .andExpect(status().isFound())
                .andExpect(redirectedUrl("/reports"))
                .andExpect(flash().attribute("successMessage", containsString("#" + REPORT_ID)));

        verify(reportService).registerReport(assertArg((ReportForm form) -> {
            assertThat(form.getMemberId()).isEqualTo("user01");
            assertThat(form.getDeviceId()).isEqualTo(DEVICE_ID);
            assertThat(form.getReportType()).isEqualTo("불법주차");
            assertThat(form.getContent()).isEqualTo("횡단보도에 주차되어 있습니다.");
        }));
    }

    @Test
    void changesReportStatus() throws Exception {
        mockMvc.perform(post("/reports/{id}/status", REPORT_ID).param("status", "처리중"))
                .andExpect(status().isFound())
                .andExpect(redirectedUrl("/reports"))
                .andExpect(flash().attributeExists("successMessage"));

        verify(reportService).changeReportStatus(REPORT_ID, "처리중");
    }

    @Test
    void deletesReport() throws Exception {
        mockMvc.perform(post("/reports/{id}/delete", REPORT_ID))
                .andExpect(status().isFound())
                .andExpect(redirectedUrl("/reports"))
                .andExpect(flash().attributeExists("successMessage"));

        verify(reportService).removeReport(REPORT_ID);
    }

    @Test
    void showsConcurrentRentalResult() throws Exception {
        ConcurrencyTestResult result = new ConcurrencyTestResult(DEVICE_ID, "user01", "user02", List.of(
                new AttemptResult("user01", true, RENTAL_ID, "대여에 성공했습니다."),
                new AttemptResult("user02", false, null, "현재 대여할 수 없는 킥보드입니다.")), "대여중");
        when(rentalService.simulateConcurrentRental(DEVICE_ID, "user01", "user02")).thenReturn(result);

        mockMvc.perform(post("/rentals/concurrency").param("deviceId", DEVICE_ID)
                        .param("member1", "user01").param("member2", "user02"))
                .andExpect(status().isOk())
                .andExpect(view().name("rentals/concurrency"))
                .andExpect(model().attribute("testResult", result));

        verify(rentalService).simulateConcurrentRental(DEVICE_ID, "user01", "user02");
    }
}
