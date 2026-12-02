package com.deu.kickboard.domain;

public class Member {
    private final String memberId;
    private final String name;
    private final String contact;
    private final int points;
    private final String gradeName;

    public Member(
            String memberId,
            String name,
            String contact,
            int points,
            String gradeName) {
        this.memberId = memberId;
        this.name = name;
        this.contact = contact;
        this.points = points;
        this.gradeName = gradeName;
    }

    public String getMemberId() {
        return memberId;
    }

    public String getName() {
        return name;
    }

    public String getContact() {
        return contact;
    }

    public int getPoints() {
        return points;
    }

    public String getGradeName() {
        return gradeName;
    }
}
