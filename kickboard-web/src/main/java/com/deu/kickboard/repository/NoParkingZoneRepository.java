package com.deu.kickboard.repository;

import com.deu.kickboard.domain.NoParkingZone;
import com.deu.kickboard.exception.DataAccessJdbcException;
import org.springframework.stereotype.Repository;

import javax.sql.DataSource;
import java.sql.Connection;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

@Repository
public class NoParkingZoneRepository {
    private final DataSource dataSource;

    public NoParkingZoneRepository(DataSource dataSource) {
        this.dataSource = dataSource;
    }

    public List<NoParkingZone> findAllZones() {
        String sql = """
                SELECT 구역ID, 구역명, 중심위도, 중심경도, 반경, 위험등급, 기본벌금액
                FROM 주차금지구역
                ORDER BY 구역ID
                """;
        List<NoParkingZone> zones = new ArrayList<>();
        try (Connection conn = dataSource.getConnection();
             Statement statement = conn.createStatement();
             ResultSet rs = statement.executeQuery(sql)) {
            while (rs.next()) {
                zones.add(new NoParkingZone(
                        rs.getString("구역ID"),
                        rs.getString("구역명"),
                        rs.getDouble("중심위도"),
                        rs.getDouble("중심경도"),
                        rs.getDouble("반경"),
                        rs.getString("위험등급"),
                        rs.getLong("기본벌금액")));
            }
            return zones;
        } catch (SQLException e) {
            throw new DataAccessJdbcException("주차금지구역 목록을 조회하지 못했습니다.", e);
        }
    }
}
