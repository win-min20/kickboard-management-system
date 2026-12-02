package com.deu.kickboard.service;

import com.deu.kickboard.domain.Kickboard;
import com.deu.kickboard.domain.Member;
import com.deu.kickboard.domain.Report;
import com.deu.kickboard.domain.ReportForm;
import com.deu.kickboard.exception.BusinessException;
import com.deu.kickboard.exception.DataAccessJdbcException;
import com.deu.kickboard.repository.KickboardRepository;
import com.deu.kickboard.repository.MemberRepository;
import com.deu.kickboard.repository.ReportRepository;
import org.springframework.stereotype.Service;

import javax.sql.DataSource;
import java.sql.SQLException;
import java.util.List;
import java.util.Set;

@Service
public class ReportService {
    private static final Set<String> REPORT_STATUSES = Set.of("접수", "처리중", "완료");

    private final DataSource dataSource;
    private final ReportRepository reportRepository;
    private final MemberRepository memberRepository;
    private final KickboardRepository kickboardRepository;

    public ReportService(DataSource dataSource, ReportRepository reportRepository,
                         MemberRepository memberRepository, KickboardRepository kickboardRepository) {
        this.dataSource = dataSource;
        this.reportRepository = reportRepository;
        this.memberRepository = memberRepository;
        this.kickboardRepository = kickboardRepository;
    }

    public List<Report> getReports(String status, String keyword) {
        return reportRepository.findAllReports(status, keyword);
    }

    public List<Member> getAllMembers() {
        return memberRepository.findAllMembers();
    }

    public List<Kickboard> getAllKickboards() {
        return kickboardRepository.findAllKickboards(null, null);
    }

    public long registerReport(ReportForm form) {
        String memberId = form.getMemberId();
        if (memberId == null || memberId.isBlank()) {
            throw new BusinessException("회원ID를 입력해 주세요.");
        }
        String deviceId = form.getDeviceId();
        if (deviceId == null || deviceId.isBlank()) {
            throw new BusinessException("기기ID를 입력해 주세요.");
        }
        String reportType = form.getReportType();
        if (reportType == null || reportType.isBlank() || reportType.strip().length() > 20) {
            throw new BusinessException("신고유형은 필수이며 20자 이하여야 합니다.");
        }
        String content = form.getContent();
        if (content == null || content.isBlank() || content.length() > 1000) {
            throw new BusinessException("신고내용은 필수이며 1000자 이하여야 합니다.");
        }

        String reporterId = memberId.strip();
        String reportedDeviceId = deviceId.strip();
        if (memberRepository.findById(reporterId).isEmpty()) {
            throw new BusinessException("회원을 찾을 수 없습니다: " + reporterId);
        }
        if (kickboardRepository.findById(reportedDeviceId).isEmpty()) {
            throw new BusinessException("킥보드를 찾을 수 없습니다: " + reportedDeviceId);
        }

        try {
            return JdbcTransaction.execute(dataSource, conn -> {
                long reportId = reportRepository.nextReportId(conn);
                reportRepository.insertReport(conn, reportId, reporterId, reportedDeviceId, reportType.strip(), content);
                return reportId;
            });
        } catch (SQLException e) {
            throw new DataAccessJdbcException("신고를 등록하지 못했습니다.", e);
        }
    }

    public void changeReportStatus(long reportId, String status) {
        if (status == null || !REPORT_STATUSES.contains(status.strip())) {
            throw new BusinessException("신고 처리상태는 접수, 처리중, 완료 중 하나여야 합니다.");
        }
        if (reportRepository.updateReportStatus(reportId, status.strip()) == 0) {
            throw new BusinessException("신고를 찾을 수 없습니다: " + reportId);
        }
    }

    public void removeReport(long reportId) {
        try {
            JdbcTransaction.execute(dataSource, conn -> {
                reportRepository.deleteReportPhotos(conn, reportId);
                int deleted = reportRepository.deleteReport(conn, reportId);
                if (deleted == 0) {
                    throw new BusinessException("삭제할 신고를 찾을 수 없습니다: " + reportId);
                }
                return null;
            });
        } catch (SQLException e) {
            throw new DataAccessJdbcException("신고를 삭제하지 못했습니다.", e);
        }
    }
}
