package com.deu.kickboard.repository;

import com.deu.kickboard.domain.Member;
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
import java.util.Optional;

@Repository
public class MemberRepository {
    private static final String SELECT_MEMBER = "SELECT 회원ID, 이름, 연락처, 보유포인트, 등급명 FROM 개인회원";

    private final DataSource dataSource;

    public MemberRepository(DataSource dataSource) {
        this.dataSource = dataSource;
    }

    public List<Member> findAllMembers() {
        String sql = SELECT_MEMBER + " ORDER BY 회원ID";
        List<Member> members = new ArrayList<>();
        try (Connection conn = dataSource.getConnection();
             Statement statement = conn.createStatement();
             ResultSet rs = statement.executeQuery(sql)) {
            while (rs.next()) {
                members.add(mapMember(rs));
            }
            return members;
        } catch (SQLException e) {
            throw new DataAccessJdbcException("회원 목록을 조회하지 못했습니다.", e);
        }
    }

    public Optional<Member> findById(String memberId) {
        String sql = SELECT_MEMBER + " WHERE 회원ID = ?";
        try (Connection conn = dataSource.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, memberId);
            try (ResultSet rs = ps.executeQuery()) {
                return rs.next() ? Optional.of(mapMember(rs)) : Optional.empty();
            }
        } catch (SQLException e) {
            throw new DataAccessJdbcException("회원을 조회하지 못했습니다.", e);
        }
    }

    private Member mapMember(ResultSet rs) throws SQLException {
        return new Member(
                rs.getString("회원ID"),
                rs.getString("이름"),
                rs.getString("연락처"),
                rs.getInt("보유포인트"),
                rs.getString("등급명"));
    }
}
