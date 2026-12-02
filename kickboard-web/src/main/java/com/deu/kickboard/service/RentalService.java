package com.deu.kickboard.service;

import com.deu.kickboard.domain.ConcurrencyTestResult;
import com.deu.kickboard.domain.ConcurrencyTestResult.AttemptResult;
import com.deu.kickboard.domain.Kickboard;
import com.deu.kickboard.domain.Member;
import com.deu.kickboard.domain.RentalHistoryItem;
import com.deu.kickboard.domain.ReturnForm;
import com.deu.kickboard.domain.ReturnFormData;
import com.deu.kickboard.domain.ReturnResult;
import com.deu.kickboard.exception.BusinessException;
import com.deu.kickboard.exception.DataAccessJdbcException;
import com.deu.kickboard.repository.KickboardRepository;
import com.deu.kickboard.repository.MemberRepository;
import com.deu.kickboard.repository.NoParkingZoneRepository;
import com.deu.kickboard.repository.RentalRepository;
import org.springframework.stereotype.Service;

import javax.sql.DataSource;
import java.sql.Connection;
import java.sql.SQLException;
import java.util.List;
import java.util.concurrent.CountDownLatch;
import java.util.concurrent.ExecutionException;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.util.concurrent.Future;

@Service
public class RentalService {
    private final DataSource dataSource;
    private final KickboardRepository kickboardRepository;
    private final RentalRepository rentalRepository;
    private final NoParkingZoneRepository noParkingZoneRepository;
    private final MemberRepository memberRepository;

    public RentalService(DataSource dataSource, KickboardRepository kickboardRepository,
                         RentalRepository rentalRepository, NoParkingZoneRepository noParkingZoneRepository,
                         MemberRepository memberRepository) {
        this.dataSource = dataSource;
        this.kickboardRepository = kickboardRepository;
        this.rentalRepository = rentalRepository;
        this.noParkingZoneRepository = noParkingZoneRepository;
        this.memberRepository = memberRepository;
    }

    public List<RentalHistoryItem> getMemberRentals(String memberId) {
        return rentalRepository.findRentalHistoryByMemberId(memberId);
    }

    public List<Member> getAllMembers() {
        return memberRepository.findAllMembers();
    }

    public ReturnFormData getReturnFormData(long rentalId) {
        return new ReturnFormData(getRental(rentalId), noParkingZoneRepository.findAllZones());
    }

    public long rentKickboard(String memberId, String deviceId) {
        String rentalMemberId = requireId(memberId, "회원ID를 입력해 주세요.");
        String rentalDeviceId = requireId(deviceId, "기기ID를 입력해 주세요.");
        if (memberRepository.findById(rentalMemberId).isEmpty()) {
            throw new BusinessException("회원을 찾을 수 없습니다: " + rentalMemberId);
        }

        try {
            return JdbcTransaction.execute(dataSource, conn -> {
                Kickboard kickboard = kickboardRepository.findByIdForUpdate(conn, rentalDeviceId)
                        .orElseThrow(() -> new BusinessException("킥보드를 찾을 수 없습니다: " + rentalDeviceId));
                if (!"대여가능".equals(kickboard.getStatus())) {
                    throw new BusinessException(
                            "현재 대여할 수 없는 킥보드입니다 (현재 상태: " + kickboard.getStatus() + ").");
                }
                long rentalId = rentalRepository.nextRentalId(conn);
                rentalRepository.insertRental(conn, rentalId, rentalMemberId, rentalDeviceId,
                        kickboard.getLatitude(), kickboard.getLongitude());
                return rentalId;
            });
        } catch (SQLException e) {
            throw new DataAccessJdbcException("킥보드를 대여하지 못했습니다.", e);
        }
    }

    public ReturnResult returnKickboard(long rentalId, ReturnForm form) {
        Double endLat = form.getEndLat();
        Double endLng = form.getEndLng();
        if (endLat == null || endLng == null || !Double.isFinite(endLat) || !Double.isFinite(endLng)) {
            throw new BusinessException("유효한 반납 위도와 경도를 입력해 주세요.");
        }

        RentalHistoryItem rental = getRental(rentalId);
        if (!rental.isInProgress()) {
            throw new BusinessException("이미 반납 완료된 대여 건입니다.");
        }
        if (rental.isLegacyPrebilled()) {
            throw new BusinessException("초기 샘플 데이터(대여번호 " + rentalId
                    + ")에는 결제내역 행이 이미 존재하여 저장 프로시저(PROC_RETURN_KICKBOARD) 실행 시 유일성 제약(ORA-00001)이 발생합니다. "
                    + "'킥보드 찾기'에서 새로 대여한 건으로 반납을 진행해 주세요.");
        }

        String zoneId = form.getZoneId();
        try {
            JdbcTransaction.execute(dataSource, conn -> {
                rentalRepository.callReturnProcedure(conn, rentalId, endLat, endLng, zoneId);
                return null;
            });
        } catch (SQLException e) {
            if (e.getErrorCode() == 1) {
                throw new BusinessException("해당 대여 건의 결제 또는 벌금 내역이 이미 존재합니다 (ORA-00001).", e);
            }
            throw new DataAccessJdbcException("킥보드를 반납하지 못했습니다.", e);
        }
        return getReturnResult(rentalId);
    }

    public ReturnResult getReturnResult(long rentalId) {
        return rentalRepository.findReturnResultByRentalId(rentalId)
                .orElseThrow(() -> new BusinessException("반납 결과를 찾을 수 없습니다: " + rentalId));
    }

    public void completePayment(long paymentId, String paymentMethod) {
        String method = paymentMethod == null || paymentMethod.isBlank() ? "신용카드" : paymentMethod.strip();
        if (rentalRepository.updatePaymentStatus(paymentId, method, "결제완료") == 0) {
            throw new BusinessException("결제내역을 찾을 수 없습니다: " + paymentId);
        }
    }

    public void payFine(long fineId) {
        if (rentalRepository.updateFinePaidStatus(fineId, "예") == 0) {
            throw new BusinessException("벌금내역을 찾을 수 없습니다: " + fineId);
        }
    }

    public ConcurrencyTestResult simulateConcurrentRental(String deviceId, String member1, String member2) {
        String rentalDeviceId = requireId(deviceId, "기기ID를 입력해 주세요.");
        String firstMember = requireId(member1, "첫 번째 회원을 선택해 주세요.");
        String secondMember = requireId(member2, "두 번째 회원을 선택해 주세요.");
        if (firstMember.equals(secondMember)) {
            throw new BusinessException("서로 다른 두 회원을 선택해 주세요.");
        }

        CountDownLatch readyLatch = new CountDownLatch(2);
        CountDownLatch startLatch = new CountDownLatch(1);
        ExecutorService executor = Executors.newFixedThreadPool(2);
        try {
            Future<AttemptResult> firstAttempt = executor.submit(
                    () -> attemptRental(firstMember, rentalDeviceId, readyLatch, startLatch));
            Future<AttemptResult> secondAttempt = executor.submit(
                    () -> attemptRental(secondMember, rentalDeviceId, readyLatch, startLatch));
            readyLatch.await();
            startLatch.countDown();

            List<AttemptResult> attempts = List.of(firstAttempt.get(), secondAttempt.get());
            String finalStatus = kickboardRepository.findById(rentalDeviceId).map(Kickboard::getStatus).orElse(null);
            return new ConcurrencyTestResult(rentalDeviceId, firstMember, secondMember, attempts, finalStatus);
        } catch (InterruptedException e) {
            Thread.currentThread().interrupt();
            throw new BusinessException("동시 대여 시뮬레이션이 중단되었습니다.", e);
        } catch (ExecutionException e) {
            throw new BusinessException("동시 대여 시뮬레이션을 완료하지 못했습니다.", e.getCause());
        } finally {
            executor.shutdownNow();
        }
    }

    private AttemptResult attemptRental(String memberId, String deviceId,
                                        CountDownLatch readyLatch, CountDownLatch startLatch)
            throws InterruptedException {
        readyLatch.countDown();
        startLatch.await();
        try {
            long rentalId = rentKickboard(memberId, deviceId);
            return new AttemptResult(memberId, true, rentalId, "대여에 성공했습니다.");
        } catch (RuntimeException e) {
            return new AttemptResult(memberId, false, null, e.getMessage());
        }
    }

    private RentalHistoryItem getRental(long rentalId) {
        return rentalRepository.findRentalById(rentalId)
                .orElseThrow(() -> new BusinessException("대여이력을 찾을 수 없습니다: " + rentalId));
    }

    private String requireId(String id, String message) {
        if (id == null || id.isBlank()) {
            throw new BusinessException(message);
        }
        return id.strip();
    }
}

final class JdbcTransaction {
    private JdbcTransaction() {
    }

    @FunctionalInterface
    interface Work<T> {
        T run(Connection conn) throws SQLException;
    }

    static <T> T execute(DataSource dataSource, Work<T> work) throws SQLException {
        try (Connection conn = dataSource.getConnection()) {
            boolean previousAutoCommit = conn.getAutoCommit();
            conn.setAutoCommit(false);

            Throwable failure = null;
            boolean transactionEnded = false;
            try {
                T result = work.run(conn);
                conn.commit();
                transactionEnded = true;
                return result;
            } catch (SQLException | RuntimeException | Error e) {
                failure = e;
                try {
                    conn.rollback();
                    transactionEnded = true;
                } catch (SQLException | RuntimeException | Error rollbackFailure) {
                    e.addSuppressed(rollbackFailure);
                }
                throw e;
            } finally {
                // Enabling auto-commit after a failed rollback could commit pending changes.
                if (transactionEnded || !previousAutoCommit) {
                    try {
                        conn.setAutoCommit(previousAutoCommit);
                    } catch (SQLException | RuntimeException | Error restoreFailure) {
                        if (failure == null) {
                            throw restoreFailure;
                        }
                        failure.addSuppressed(restoreFailure);
                    }
                }
            }
        }
    }
}
