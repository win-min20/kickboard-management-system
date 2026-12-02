package com.deu.kickboard.repository;

import com.deu.kickboard.domain.Kickboard;
import com.deu.kickboard.exception.DataAccessJdbcException;
import org.springframework.stereotype.Repository;

import javax.sql.DataSource;
import java.sql.Connection;
import java.sql.Date;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Types;
import java.time.LocalDate;
import java.util.ArrayList;
import java.util.List;
import java.util.Locale;
import java.util.Optional;

@Repository
public class KickboardRepository {
    private static final String SELECT_KICKBOARD = """
            SELECT 기기ID, 모델명, 제조일자, 누적주행거리, 배터리잔량, 위도, 경도, 기기상태
            FROM 킥보드
            """;
    private static final String FIND_BY_ID = SELECT_KICKBOARD + "WHERE 기기ID = ?";
    private static final String KEYWORD_FILTER = " AND (UPPER(기기ID) LIKE ? OR UPPER(모델명) LIKE ?)";

    private final DataSource dataSource;

    public KickboardRepository(DataSource dataSource) {
        this.dataSource = dataSource;
    }

    public List<Kickboard> findAvailableKickboards(String keyword, Integer minBattery) {
        boolean filterByKeyword = keyword != null && !keyword.isBlank();
        StringBuilder sql = new StringBuilder(SELECT_KICKBOARD).append("WHERE 기기상태 = '대여가능'");
        if (filterByKeyword) {
            sql.append(KEYWORD_FILTER);
        }
        if (minBattery != null) {
            sql.append(" AND 배터리잔량 >= ?");
        }
        sql.append(" ORDER BY 배터리잔량 DESC, 기기ID ASC");

        try (Connection conn = dataSource.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql.toString())) {
            int index = 1;
            if (filterByKeyword) {
                index = bindKeyword(ps, index, keyword);
            }
            if (minBattery != null) {
                ps.setInt(index, minBattery);
            }
            return readKickboards(ps);
        } catch (SQLException e) {
            throw new DataAccessJdbcException("대여 가능한 킥보드를 조회하지 못했습니다.", e);
        }
    }

    public List<Kickboard> findAllKickboards(String status, String keyword) {
        boolean filterByStatus = status != null && !status.isBlank();
        boolean filterByKeyword = keyword != null && !keyword.isBlank();
        StringBuilder sql = new StringBuilder(SELECT_KICKBOARD).append("WHERE 1 = 1");
        if (filterByStatus) {
            sql.append(" AND 기기상태 = ?");
        }
        if (filterByKeyword) {
            sql.append(KEYWORD_FILTER);
        }
        sql.append(" ORDER BY 기기ID ASC");

        try (Connection conn = dataSource.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql.toString())) {
            int index = 1;
            if (filterByStatus) {
                ps.setString(index++, status.trim());
            }
            if (filterByKeyword) {
                bindKeyword(ps, index, keyword);
            }
            return readKickboards(ps);
        } catch (SQLException e) {
            throw new DataAccessJdbcException("킥보드 목록을 조회하지 못했습니다.", e);
        }
    }

    public Optional<Kickboard> findById(String deviceId) {
        try (Connection conn = dataSource.getConnection()) {
            return findOne(conn, FIND_BY_ID, deviceId);
        } catch (SQLException e) {
            throw new DataAccessJdbcException("킥보드를 조회하지 못했습니다.", e);
        }
    }

    public Optional<Kickboard> findByIdForUpdate(Connection conn, String deviceId) throws SQLException {
        return findOne(conn, FIND_BY_ID + " FOR UPDATE", deviceId);
    }

    public int insertKickboard(Kickboard kickboard) {
        String sql = """
                INSERT INTO 킥보드 (기기ID, 모델명, 제조일자, 누적주행거리, 배터리잔량, 위도, 경도, 기기상태)
                VALUES (?, ?, ?, ?, ?, ?, ?, ?)
                """;
        try (Connection conn = dataSource.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, kickboard.getDeviceId());
            bindKickboardDetails(ps, 2, kickboard);
            return ps.executeUpdate();
        } catch (SQLException e) {
            throw new DataAccessJdbcException("킥보드를 등록하지 못했습니다.", e);
        }
    }

    public int updateKickboard(Kickboard kickboard) {
        String sql = """
                UPDATE 킥보드
                SET 모델명 = ?, 제조일자 = ?, 누적주행거리 = ?, 배터리잔량 = ?, 위도 = ?, 경도 = ?, 기기상태 = ?
                WHERE 기기ID = ?
                """;
        try (Connection conn = dataSource.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            bindKickboardDetails(ps, 1, kickboard);
            ps.setString(8, kickboard.getDeviceId());
            return ps.executeUpdate();
        } catch (SQLException e) {
            throw new DataAccessJdbcException("킥보드를 수정하지 못했습니다.", e);
        }
    }

    public int deleteKickboard(String deviceId) {
        String sql = "DELETE FROM 킥보드 WHERE 기기ID = ?";
        try (Connection conn = dataSource.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, deviceId);
            return ps.executeUpdate();
        } catch (SQLException e) {
            throw new DataAccessJdbcException("킥보드를 삭제하지 못했습니다.", e);
        }
    }

    private Optional<Kickboard> findOne(Connection conn, String sql, String deviceId) throws SQLException {
        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, deviceId);
            try (ResultSet rs = ps.executeQuery()) {
                return rs.next() ? Optional.of(mapKickboard(rs)) : Optional.empty();
            }
        }
    }

    private List<Kickboard> readKickboards(PreparedStatement ps) throws SQLException {
        List<Kickboard> kickboards = new ArrayList<>();
        try (ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                kickboards.add(mapKickboard(rs));
            }
        }
        return kickboards;
    }

    private int bindKeyword(PreparedStatement ps, int index, String keyword) throws SQLException {
        String pattern = "%" + keyword.trim().toUpperCase(Locale.ROOT) + "%";
        ps.setString(index++, pattern);
        ps.setString(index++, pattern);
        return index;
    }

    private void bindKickboardDetails(PreparedStatement ps, int index, Kickboard kickboard) throws SQLException {
        ps.setString(index++, kickboard.getModelName());
        LocalDate manufactureDate = kickboard.getManufactureDate();
        if (manufactureDate == null) {
            ps.setNull(index++, Types.DATE);
        } else {
            ps.setDate(index++, Date.valueOf(manufactureDate));
        }
        ps.setDouble(index++, kickboard.getCumulativeDistance());
        ps.setInt(index++, kickboard.getBatteryLevel());
        ps.setDouble(index++, kickboard.getLatitude());
        ps.setDouble(index++, kickboard.getLongitude());
        ps.setString(index, kickboard.getStatus());
    }

    private Kickboard mapKickboard(ResultSet rs) throws SQLException {
        Date manufactureDate = rs.getDate("제조일자");
        return new Kickboard(
                rs.getString("기기ID"),
                rs.getString("모델명"),
                manufactureDate == null ? null : manufactureDate.toLocalDate(),
                rs.getDouble("누적주행거리"),
                rs.getInt("배터리잔량"),
                rs.getDouble("위도"),
                rs.getDouble("경도"),
                rs.getString("기기상태"));
    }
}
