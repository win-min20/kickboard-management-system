package com.deu.kickboard.repository;

import com.deu.kickboard.domain.Report;
import com.deu.kickboard.exception.DataAccessJdbcException;
import org.springframework.stereotype.Repository;

import javax.sql.DataSource;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;
import java.util.Locale;

@Repository
public class ReportRepository {
    private final DataSource dataSource;

    public ReportRepository(DataSource dataSource) {
        this.dataSource = dataSource;
    }

    public List<Report> findAllReports(String status, String keyword) {
        boolean filterByStatus = status != null && !status.isBlank();
        boolean filterByKeyword = keyword != null && !keyword.isBlank();
        StringBuilder sql = new StringBuilder("""
                SELECT s.신고번호, s.회원ID, s.기기ID, s.신고유형, s.신고내용, s.처리상태, s.신고일시,
                       (SELECT COUNT(*) FROM 신고사진 sp WHERE sp.신고번호 = s.신고번호) AS 사진수
                FROM 신고관리 s
                WHERE 1 = 1
                """);
        if (filterByStatus) {
            sql.append(" AND s.처리상태 = ?");
        }
        if (filterByKeyword) {
            sql.append("""
                     AND (UPPER(s.회원ID) LIKE ? OR UPPER(s.기기ID) LIKE ?
                          OR UPPER(s.신고유형) LIKE ? OR UPPER(s.신고내용) LIKE ?)
                    """);
        }
        sql.append(" ORDER BY s.신고일시 DESC, s.신고번호 DESC");

        List<Report> reports = new ArrayList<>();
        try (Connection conn = dataSource.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql.toString())) {
            int index = 1;
            if (filterByStatus) {
                ps.setString(index++, status.trim());
            }
            if (filterByKeyword) {
                String pattern = "%" + keyword.trim().toUpperCase(Locale.ROOT) + "%";
                ps.setString(index++, pattern);
                ps.setString(index++, pattern);
                ps.setString(index++, pattern);
                ps.setString(index, pattern);
            }
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    reports.add(new Report(
                            rs.getLong("신고번호"),
                            rs.getString("회원ID"),
                            rs.getString("기기ID"),
                            rs.getString("신고유형"),
                            rs.getString("신고내용"),
                            rs.getString("처리상태"),
                            rs.getTimestamp("신고일시").toLocalDateTime(),
                            rs.getInt("사진수")));
                }
            }
            return reports;
        } catch (SQLException e) {
            throw new DataAccessJdbcException("신고 목록을 조회하지 못했습니다.", e);
        }
    }

    public long nextReportId(Connection conn) throws SQLException {
        String sql = "SELECT NVL(MAX(신고번호), 0) + 1 FROM 신고관리";
        try (Statement statement = conn.createStatement();
             ResultSet rs = statement.executeQuery(sql)) {
            if (!rs.next()) {
                throw new SQLException("다음 신고번호를 조회하지 못했습니다.");
            }
            return rs.getLong(1);
        }
    }

    public void insertReport(Connection conn, long reportId, String memberId, String deviceId,
                             String reportType, String content) throws SQLException {
        String sql = """
                INSERT INTO 신고관리 (신고번호, 회원ID, 기기ID, 신고유형, 신고내용, 처리상태, 신고일시)
                VALUES (?, ?, ?, ?, ?, '접수', SYSDATE)
                """;
        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setLong(1, reportId);
            ps.setString(2, memberId);
            ps.setString(3, deviceId);
            ps.setString(4, reportType);
            ps.setString(5, content);
            ps.executeUpdate();
        }
    }

    public int updateReportStatus(long reportId, String status) {
        String sql = "UPDATE 신고관리 SET 처리상태 = ? WHERE 신고번호 = ?";
        try (Connection conn = dataSource.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, status);
            ps.setLong(2, reportId);
            return ps.executeUpdate();
        } catch (SQLException e) {
            throw new DataAccessJdbcException("신고 처리상태를 수정하지 못했습니다.", e);
        }
    }

    public int deleteReportPhotos(Connection conn, long reportId) throws SQLException {
        String sql = "DELETE FROM 신고사진 WHERE 신고번호 = ?";
        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setLong(1, reportId);
            return ps.executeUpdate();
        }
    }

    public int deleteReport(Connection conn, long reportId) throws SQLException {
        String sql = "DELETE FROM 신고관리 WHERE 신고번호 = ?";
        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setLong(1, reportId);
            return ps.executeUpdate();
        }
    }
}
