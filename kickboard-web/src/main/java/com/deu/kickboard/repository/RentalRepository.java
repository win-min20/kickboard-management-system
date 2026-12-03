package com.deu.kickboard.repository;

import com.deu.kickboard.domain.RentalHistoryItem;
import com.deu.kickboard.domain.ReturnResult;
import com.deu.kickboard.exception.DataAccessJdbcException;
import org.springframework.stereotype.Repository;

import javax.sql.DataSource;
import java.sql.CallableStatement;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.sql.Timestamp;
import java.sql.Types;
import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.List;
import java.util.Optional;

@Repository
public class RentalRepository {
    private static final String RENTAL_WITH_PAYMENT_AND_FINE = """
            FROM 대여이력 r
            LEFT JOIN 결제내역 p ON p.대여번호 = r.대여번호
            LEFT JOIN 벌금부과 f ON f.대여번호 = r.대여번호
            """;
    private static final String SELECT_RENTAL_HISTORY = """
            SELECT r.대여번호, r.회원ID, r.기기ID, r.대여시작일시, r.대여종료일시,
                   r.시작위도, r.시작경도, r.종료위도, r.종료경도, r.총이용거리,
                   p.결제번호, p.결제금액, p.결제수단, p.결제상태,
                   f.벌금번호, f.구역ID, f.최종벌금액, f.납부여부
            """ + RENTAL_WITH_PAYMENT_AND_FINE;

    private final DataSource dataSource;

    public RentalRepository(DataSource dataSource) {
        this.dataSource = dataSource;
    }

    public List<RentalHistoryItem> findRentalHistoryByMemberId(String memberId) {
        String sql = SELECT_RENTAL_HISTORY + "WHERE r.회원ID = ? ORDER BY r.대여시작일시 DESC, r.대여번호 DESC";
        List<RentalHistoryItem> rentals = new ArrayList<>();
        try (Connection conn = dataSource.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, memberId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    rentals.add(mapRentalHistoryItem(rs));
                }
            }
            return rentals;
        } catch (SQLException e) {
            throw new DataAccessJdbcException("회원의 대여이력을 조회하지 못했습니다.", e);
        }
    }

    public Optional<RentalHistoryItem> findRentalById(long rentalId) {
        String sql = SELECT_RENTAL_HISTORY + "WHERE r.대여번호 = ?";
        try (Connection conn = dataSource.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setLong(1, rentalId);
            try (ResultSet rs = ps.executeQuery()) {
                return rs.next() ? Optional.of(mapRentalHistoryItem(rs)) : Optional.empty();
            }
        } catch (SQLException e) {
            throw new DataAccessJdbcException("대여이력을 조회하지 못했습니다.", e);
        }
    }

    public long nextRentalId(Connection conn) throws SQLException {
        String sql = "SELECT SEQ_RENTAL_ID.NEXTVAL FROM DUAL";
        try (Statement statement = conn.createStatement();
             ResultSet rs = statement.executeQuery(sql)) {
            if (!rs.next()) {
                throw new SQLException("다음 대여번호를 조회하지 못했습니다.");
            }
            return rs.getLong(1);
        }
    }

    public void insertRental(Connection conn, long rentalId, String memberId, String deviceId,
                             double startLat, double startLng) throws SQLException {
        String sql = """
                INSERT INTO 대여이력 (대여번호, 회원ID, 기기ID, 대여시작일시, 시작위도, 시작경도, 총이용거리)
                VALUES (?, ?, ?, SYSDATE, ?, ?, 0)
                """;
        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setLong(1, rentalId);
            ps.setString(2, memberId);
            ps.setString(3, deviceId);
            ps.setDouble(4, startLat);
            ps.setDouble(5, startLng);
            ps.executeUpdate();
        }
    }

    public void callReturnProcedure(Connection conn, long rentalId, double endLat, double endLng,
                                    String zoneId) throws SQLException {
        try (CallableStatement cs = conn.prepareCall("{call PROC_RETURN_KICKBOARD(?, ?, ?, ?)}")) {
            cs.setLong(1, rentalId);
            cs.setDouble(2, endLat);
            cs.setDouble(3, endLng);
            if (zoneId == null || zoneId.isBlank()) {
                cs.setNull(4, Types.VARCHAR);
            } else {
                cs.setString(4, zoneId.trim());
            }
            cs.execute();
        }
    }

    public Optional<ReturnResult> findReturnResultByRentalId(long rentalId) {
        String sql = """
                SELECT r.대여번호, r.회원ID, r.기기ID, r.대여시작일시, r.대여종료일시,
                       r.종료위도, r.종료경도, p.결제번호, p.결제금액, p.결제상태,
                       f.벌금번호, f.구역ID, z.구역명, f.최종벌금액, f.납부여부
                """ + RENTAL_WITH_PAYMENT_AND_FINE + """
                LEFT JOIN 주차금지구역 z ON z.구역ID = f.구역ID
                WHERE r.대여번호 = ?
                """;
        try (Connection conn = dataSource.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setLong(1, rentalId);
            try (ResultSet rs = ps.executeQuery()) {
                return rs.next() ? Optional.of(mapReturnResult(rs)) : Optional.empty();
            }
        } catch (SQLException e) {
            throw new DataAccessJdbcException("반납 결과를 조회하지 못했습니다.", e);
        }
    }

    public int updatePaymentStatus(long paymentId, String paymentMethod, String status) {
        String sql = "UPDATE 결제내역 SET 결제수단 = ?, 결제상태 = ? WHERE 결제번호 = ?";
        try (Connection conn = dataSource.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, paymentMethod);
            ps.setString(2, status);
            ps.setLong(3, paymentId);
            return ps.executeUpdate();
        } catch (SQLException e) {
            throw new DataAccessJdbcException("결제상태를 수정하지 못했습니다.", e);
        }
    }

    public int updateFinePaidStatus(long fineId, String paidYn) {
        String sql = "UPDATE 벌금부과 SET 납부여부 = ? WHERE 벌금번호 = ?";
        try (Connection conn = dataSource.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, paidYn);
            ps.setLong(2, fineId);
            return ps.executeUpdate();
        } catch (SQLException e) {
            throw new DataAccessJdbcException("벌금 납부여부를 수정하지 못했습니다.", e);
        }
    }

    private RentalHistoryItem mapRentalHistoryItem(ResultSet rs) throws SQLException {
        return new RentalHistoryItem(
                rs.getLong("대여번호"),
                rs.getString("회원ID"),
                rs.getString("기기ID"),
                readDateTime(rs, "대여시작일시"),
                readDateTime(rs, "대여종료일시"),
                readNullableDouble(rs, "시작위도"),
                readNullableDouble(rs, "시작경도"),
                readNullableDouble(rs, "종료위도"),
                readNullableDouble(rs, "종료경도"),
                rs.getDouble("총이용거리"),
                readNullableLong(rs, "결제번호"),
                readNullableLong(rs, "결제금액"),
                rs.getString("결제수단"),
                rs.getString("결제상태"),
                readNullableLong(rs, "벌금번호"),
                rs.getString("구역ID"),
                readNullableLong(rs, "최종벌금액"),
                rs.getString("납부여부"));
    }

    private ReturnResult mapReturnResult(ResultSet rs) throws SQLException {
        return new ReturnResult(
                rs.getLong("대여번호"),
                rs.getString("회원ID"),
                rs.getString("기기ID"),
                readDateTime(rs, "대여시작일시"),
                readDateTime(rs, "대여종료일시"),
                readNullableDouble(rs, "종료위도"),
                readNullableDouble(rs, "종료경도"),
                readNullableLong(rs, "결제번호"),
                readNullableLong(rs, "결제금액"),
                rs.getString("결제상태"),
                readNullableLong(rs, "벌금번호"),
                rs.getString("구역ID"),
                rs.getString("구역명"),
                readNullableLong(rs, "최종벌금액"),
                rs.getString("납부여부"));
    }

    private LocalDateTime readDateTime(ResultSet rs, String column) throws SQLException {
        Timestamp timestamp = rs.getTimestamp(column);
        return timestamp == null ? null : timestamp.toLocalDateTime();
    }

    private Double readNullableDouble(ResultSet rs, String column) throws SQLException {
        double value = rs.getDouble(column);
        return rs.wasNull() ? null : value;
    }

    private Long readNullableLong(ResultSet rs, String column) throws SQLException {
        long value = rs.getLong(column);
        return rs.wasNull() ? null : value;
    }
}
