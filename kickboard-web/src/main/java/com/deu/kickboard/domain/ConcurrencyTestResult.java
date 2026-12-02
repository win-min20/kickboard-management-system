package com.deu.kickboard.domain;

import java.util.List;

public class ConcurrencyTestResult {
    private final String deviceId;
    private final String member1;
    private final String member2;
    private final List<AttemptResult> attempts;
    private final String finalKickboardStatus;

    public ConcurrencyTestResult(String deviceId, String member1, String member2,
                                 List<AttemptResult> attempts, String finalKickboardStatus) {
        this.deviceId = deviceId;
        this.member1 = member1;
        this.member2 = member2;
        this.attempts = List.copyOf(attempts);
        this.finalKickboardStatus = finalKickboardStatus;
    }

    public String getDeviceId() {
        return deviceId;
    }

    public String getMember1() {
        return member1;
    }

    public String getMember2() {
        return member2;
    }

    public List<AttemptResult> getAttempts() {
        return attempts;
    }

    public String getFinalKickboardStatus() {
        return finalKickboardStatus;
    }

    public static class AttemptResult {
        private final String memberId;
        private final boolean success;
        private final Long rentalId;
        private final String message;

        public AttemptResult(String memberId, boolean success, Long rentalId, String message) {
            this.memberId = memberId;
            this.success = success;
            this.rentalId = rentalId;
            this.message = message;
        }

        public String getMemberId() {
            return memberId;
        }

        public boolean isSuccess() {
            return success;
        }

        public Long getRentalId() {
            return rentalId;
        }

        public String getMessage() {
            return message;
        }
    }
}
