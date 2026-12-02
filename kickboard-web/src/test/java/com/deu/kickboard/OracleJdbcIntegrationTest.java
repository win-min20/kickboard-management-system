package com.deu.kickboard;

import com.deu.kickboard.domain.ConcurrencyTestResult;
import com.deu.kickboard.domain.ConcurrencyTestResult.AttemptResult;
import com.deu.kickboard.domain.Kickboard;
import com.deu.kickboard.domain.KickboardForm;
import com.deu.kickboard.domain.Report;
import com.deu.kickboard.domain.ReportForm;
import com.deu.kickboard.domain.ReturnForm;
import com.deu.kickboard.domain.ReturnResult;
import com.deu.kickboard.exception.BusinessException;
import com.deu.kickboard.exception.DataAccessJdbcException;
import com.deu.kickboard.service.KickboardService;
import com.deu.kickboard.service.RentalService;
import com.deu.kickboard.service.ReportService;
import org.junit.jupiter.api.AfterEach;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.parallel.Execution;
import org.junit.jupiter.api.parallel.ExecutionMode;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.context.SpringBootTest;

import javax.sql.DataSource;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.time.LocalDate;
import java.util.List;
import java.util.UUID;

import static org.assertj.core.api.Assertions.assertThat;
import static org.assertj.core.api.Assertions.assertThatThrownBy;

@SpringBootTest
@Execution(ExecutionMode.SAME_THREAD)
class OracleJdbcIntegrationTest {
    @Autowired
    private DataSource dataSource;

    @Autowired
    private KickboardService kickboardService;

    @Autowired
    private RentalService rentalService;

    @Autowired
    private ReportService reportService;

    private String testDeviceId;

    @AfterEach
    void removeTestData() throws SQLException {
        if (testDeviceId == null) {
            return;
        }

        try (Connection connection = dataSource.getConnection()) {
            connection.setAutoCommit(false);
            try {
                deleteForDevice(connection, """
                        DELETE FROM 벌금부과 WHERE 대여번호 IN (SELECT 대여번호 FROM 대여이력 WHERE 기기ID = ?)
                        """);
                deleteForDevice(connection, """
                        DELETE FROM 결제내역 WHERE 대여번호 IN (SELECT 대여번호 FROM 대여이력 WHERE 기기ID = ?)
                        """);
                deleteForDevice(connection, "DELETE FROM 대여이력 WHERE 기기ID = ?");
                deleteForDevice(connection, """
                        DELETE FROM 신고사진 WHERE 신고번호 IN (SELECT 신고번호 FROM 신고관리 WHERE 기기ID = ?)
                        """);
                deleteForDevice(connection, "DELETE FROM 신고관리 WHERE 기기ID = ?");
                deleteForDevice(connection, "DELETE FROM 킥보드 WHERE 기기ID = ?");
                connection.commit();
            } catch (SQLException failure) {
                try {
                    connection.rollback();
                } catch (SQLException rollbackFailure) {
                    failure.addSuppressed(rollbackFailure);
                }
                throw failure;
            }
        }
    }

    @Test
    void kickboardCrudAndFkProtection() {
        KickboardForm form = registerTestKickboard("KB-TST-01");
        String deviceId = form.getDeviceId();

        assertThat(kickboardService.searchKickboards("대여가능", deviceId)).singleElement().satisfies(board -> {
            assertThat(board.getDeviceId()).isEqualTo(deviceId);
            assertThat(board.getModelName()).isEqualTo(form.getModelName());
            assertThat(board.getManufactureDate()).isEqualTo(form.getManufactureDate());
            assertThat(board.getBatteryLevel()).isEqualTo(90);
        });

        form.setModelName("Updated Oracle test model");
        form.setBatteryLevel(65);
        form.setCumulativeDistance(12.5);
        form.setStatus("정비중");
        kickboardService.modifyKickboard(deviceId, form);

        Kickboard updated = kickboardService.getKickboard(deviceId);
        assertThat(updated.getModelName()).isEqualTo(form.getModelName());
        assertThat(updated.getBatteryLevel()).isEqualTo(65);
        assertThat(updated.getCumulativeDistance()).isEqualTo(12.5);
        assertThat(updated.getStatus()).isEqualTo("정비중");

        kickboardService.removeKickboard(deviceId);
        assertThat(kickboardService.searchKickboards(null, deviceId)).isEmpty();

        Kickboard seed = kickboardService.getKickboard("KB-001");
        assertThatThrownBy(() -> kickboardService.removeKickboard("KB-001"))
                .hasMessageContaining("ORA-02292")
                .isInstanceOfSatisfying(BusinessException.class, blocked ->
                        assertThat(blocked.getCause()).isInstanceOfSatisfying(DataAccessJdbcException.class,
                                cause -> assertThat(cause.getErrorCode()).isEqualTo(2292)));
        assertThat(kickboardService.getKickboard("KB-001")).usingRecursiveComparison().isEqualTo(seed);
    }

    @Test
    void rentTriggersStatusChangeAndReturnCallsProcedureWithFine() {
        String deviceId = registerTestKickboard("KB-TST-01").getDeviceId();
        assertThat(kickboardService.getAvailableKickboards(deviceId, null))
                .extracting(Kickboard::getDeviceId).containsExactly(deviceId);

        long rentalId = rentalService.rentKickboard("user01", deviceId);

        assertThat(kickboardService.getKickboard(deviceId).getStatus()).isEqualTo("대여중");
        assertThat(kickboardService.getAvailableKickboards(deviceId, null)).isEmpty();

        ReturnForm form = returnForm(35.1585, 129.062, "ZONE03");
        ReturnResult returned = rentalService.returnKickboard(rentalId, form);

        Kickboard board = kickboardService.getKickboard(deviceId);
        assertThat(board.getStatus()).isEqualTo("대여가능");
        assertThat(board.getLatitude()).isEqualTo(form.getEndLat());
        assertThat(board.getLongitude()).isEqualTo(form.getEndLng());
        assertThat(returned.getRentalId()).isEqualTo(rentalId);
        assertThat(returned.getEndTime()).isNotNull();
        assertThat(returned.getEndLat()).isEqualTo(form.getEndLat());
        assertThat(returned.getEndLng()).isEqualTo(form.getEndLng());
        assertThat(returned.getPaymentId()).isNotNull();
        assertThat(returned.getPaymentAmount()).isGreaterThanOrEqualTo(1000L);
        assertThat(returned.getPaymentStatus()).isEqualTo("결제대기");
        assertThat(returned.getFineId()).isNotNull();
        assertThat(returned.getZoneId()).isEqualTo("ZONE03");
        assertThat(returned.getFineAmount()).isEqualTo(15000L);
        assertThat(returned.getFinePaidYn()).isEqualTo("아니요");

        rentalService.completePayment(returned.getPaymentId(), "신용카드");
        rentalService.payFine(returned.getFineId());

        ReturnResult paid = rentalService.getReturnResult(rentalId);
        assertThat(paid.getPaymentStatus()).isEqualTo("결제완료");
        assertThat(paid.getFinePaidYn()).isEqualTo("예");
    }

    @Test
    void returnWithoutZoneCreatesNoFine() throws SQLException {
        String deviceId = registerTestKickboard("KB-TST-01").getDeviceId();
        long rentalId = rentalService.rentKickboard("user01", deviceId);

        ReturnResult returned = rentalService.returnKickboard(rentalId, returnForm(35.15, 129.07, null));

        assertThat(returned.getEndTime()).isNotNull();
        assertThat(returned.getPaymentId()).isNotNull();
        assertThat(returned.getPaymentStatus()).isEqualTo("결제대기");
        assertThat(returned.getFineId()).isNull();
        assertThat(countRows("SELECT COUNT(*) FROM 결제내역 WHERE 대여번호 = ?", rentalId)).isOne();
        assertThat(countRows("SELECT COUNT(*) FROM 벌금부과 WHERE 대여번호 = ?", rentalId)).isZero();
    }

    @Test
    void legacyPrebilledRentalIsBlockedGracefully() {
        long seedRentalId = 12L;
        ReturnResult seed = rentalService.getReturnResult(seedRentalId);
        assertThat(seed.getEndTime()).isNull();
        assertThat(seed.getPaymentId()).isNotNull();
        Kickboard seedBoard = kickboardService.getKickboard(seed.getDeviceId());

        assertThatThrownBy(() -> rentalService.returnKickboard(seedRentalId, returnForm(35.15, 129.07, null)))
                .isInstanceOf(BusinessException.class)
                .hasMessageContaining("초기 샘플 데이터(대여번호 12)")
                .hasMessageContaining("새로 대여한 건으로 반납")
                .hasNoCause();

        assertThat(rentalService.getReturnResult(seedRentalId)).usingRecursiveComparison().isEqualTo(seed);
        assertThat(kickboardService.getKickboard(seed.getDeviceId())).usingRecursiveComparison().isEqualTo(seedBoard);
    }

    @Test
    void concurrentRentalAllowsOnlyOneWinner() throws SQLException {
        String deviceId = registerTestKickboard("KB-TST-02").getDeviceId();

        ConcurrencyTestResult result = rentalService.simulateConcurrentRental(deviceId, "user01", "user02");

        assertThat(result.getAttempts()).extracting(AttemptResult::getMemberId)
                .containsExactlyInAnyOrder("user01", "user02");
        assertThat(result.getAttempts()).filteredOn(AttemptResult::isSuccess).singleElement()
                .satisfies(winner -> assertThat(winner.getRentalId()).isNotNull());
        assertThat(result.getAttempts()).filteredOn(attempt -> !attempt.isSuccess()).singleElement()
                .satisfies(loser -> {
                    assertThat(loser.getRentalId()).isNull();
                    assertThat(loser.getMessage()).contains("현재 대여할 수 없는 킥보드");
                });
        assertThat(countRows("SELECT COUNT(*) FROM 대여이력 WHERE 기기ID = ?", deviceId)).isOne();
        assertThat(result.getFinalKickboardStatus()).isEqualTo("대여중");
        assertThat(kickboardService.getKickboard(deviceId).getStatus()).isEqualTo("대여중");
    }

    @Test
    void reportCrudAndTransactionalDelete() throws SQLException {
        String deviceId = registerTestKickboard("KB-TST-03").getDeviceId();
        ReportForm form = new ReportForm();
        form.setMemberId("user01");
        form.setDeviceId(deviceId);
        form.setReportType("불법주차");
        form.setContent("Oracle 통합 테스트 신고");

        long reportId = reportService.registerReport(form);

        assertThat(reportService.getReports("접수", deviceId)).singleElement().satisfies(report -> {
            assertThat(report.getReportId()).isEqualTo(reportId);
            assertThat(report.getDeviceId()).isEqualTo(deviceId);
            assertThat(report.getMemberId()).isEqualTo(form.getMemberId());
            assertThat(report.getReportType()).isEqualTo(form.getReportType());
            assertThat(report.getContent()).isEqualTo(form.getContent());
            assertThat(report.getPhotoCount()).isZero();
        });

        reportService.changeReportStatus(reportId, "처리중");
        insertReportPhoto(reportId, deviceId);

        List<Report> reports = reportService.getReports("처리중", deviceId);
        assertThat(reports).singleElement().satisfies(report -> {
            assertThat(report.getReportId()).isEqualTo(reportId);
            assertThat(report.getStatus()).isEqualTo("처리중");
            assertThat(report.getPhotoCount()).isOne();
        });

        reportService.removeReport(reportId);

        assertThat(countRows("SELECT COUNT(*) FROM 신고관리 WHERE 신고번호 = ?", reportId)).isZero();
        assertThat(countRows("SELECT COUNT(*) FROM 신고사진 WHERE 사진ID = ?", deviceId)).isZero();
    }

    private KickboardForm registerTestKickboard(String prefix) {
        KickboardForm form = new KickboardForm();
        form.setDeviceId(prefix + "-" + UUID.randomUUID().toString().replace("-", "").substring(0, 10));
        form.setModelName("Oracle test model");
        form.setManufactureDate(LocalDate.of(2026, 5, 20));
        form.setCumulativeDistance(0.0);
        form.setBatteryLevel(90);
        form.setLatitude(35.15);
        form.setLongitude(129.06);
        form.setStatus("대여가능");
        kickboardService.registerKickboard(form);
        testDeviceId = form.getDeviceId();
        return form;
    }

    private ReturnForm returnForm(double latitude, double longitude, String zoneId) {
        ReturnForm form = new ReturnForm();
        form.setEndLat(latitude);
        form.setEndLng(longitude);
        form.setZoneId(zoneId);
        return form;
    }

    private void deleteForDevice(Connection connection, String sql) throws SQLException {
        try (PreparedStatement statement = connection.prepareStatement(sql)) {
            statement.setString(1, testDeviceId);
            statement.executeUpdate();
        }
    }

    private int countRows(String sql, Object parameter) throws SQLException {
        try (Connection connection = dataSource.getConnection();
             PreparedStatement statement = connection.prepareStatement(sql)) {
            statement.setObject(1, parameter);
            try (ResultSet rows = statement.executeQuery()) {
                rows.next();
                return rows.getInt(1);
            }
        }
    }

    private void insertReportPhoto(long reportId, String photoId) throws SQLException {
        try (Connection connection = dataSource.getConnection();
             PreparedStatement statement = connection.prepareStatement("""
                     INSERT INTO 신고사진 (사진ID, 신고번호, 사진URL) VALUES (?, ?, ?)
                     """)) {
            statement.setString(1, photoId);
            statement.setLong(2, reportId);
            statement.setString(3, "https://example.invalid/test-report.jpg");
            assertThat(statement.executeUpdate()).isOne();
        }
    }
}
