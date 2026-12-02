package com.deu.kickboard.controller;

import com.deu.kickboard.domain.Member;
import jakarta.servlet.http.HttpSession;
import org.springframework.ui.Model;

import java.util.List;

final class MemberSessionHelper {
    private static final String MEMBER_KEY = "currentMemberId";
    private static final String DEFAULT_MEMBER = "user01";

    private MemberSessionHelper() {
    }

    static String resolve(HttpSession session, String requestedMemberId) {
        if (requestedMemberId != null && !requestedMemberId.isBlank()) {
            String memberId = requestedMemberId.strip();
            session.setAttribute(MEMBER_KEY, memberId);
            return memberId;
        }
        Object currentMember = session.getAttribute(MEMBER_KEY);
        return currentMember instanceof String memberId ? memberId : DEFAULT_MEMBER;
    }

    static void populateHeader(Model model, HttpSession session, List<Member> members) {
        String currentMemberId = resolve(session, null);
        model.addAttribute("currentMemberId", currentMemberId);
        model.addAttribute("members", members);
        model.addAttribute("currentMemberListed",
                members.stream().anyMatch(member -> currentMemberId.equals(member.getMemberId())));
    }
}
