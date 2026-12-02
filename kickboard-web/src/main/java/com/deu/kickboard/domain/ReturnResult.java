package com.deu.kickboard.domain;

import java.time.LocalDateTime;

public class ReturnResult {
    private final long rentalId;
    private final String memberId;
    private final String deviceId;
    private final LocalDateTime startTime;
    private final LocalDateTime endTime;
    private final Double endLat;
    private final Double endLng;
    private final Long paymentId;
    private final Long paymentAmount;
    private final String paymentStatus;
    private final Long fineId;
    private final String zoneId;
    private final String zoneName;
    private final Long fineAmount;
    private final String finePaidYn;

    public ReturnResult(
            long rentalId,
            String memberId,
            String deviceId,
            LocalDateTime startTime,
            LocalDateTime endTime,
            Double endLat,
            Double endLng,
            Long paymentId,
            Long paymentAmount,
            String paymentStatus,
            Long fineId,
            String zoneId,
            String zoneName,
            Long fineAmount,
            String finePaidYn) {
        this.rentalId = rentalId;
        this.memberId = memberId;
        this.deviceId = deviceId;
        this.startTime = startTime;
        this.endTime = endTime;
        this.endLat = endLat;
        this.endLng = endLng;
        this.paymentId = paymentId;
        this.paymentAmount = paymentAmount;
        this.paymentStatus = paymentStatus;
        this.fineId = fineId;
        this.zoneId = zoneId;
        this.zoneName = zoneName;
        this.fineAmount = fineAmount;
        this.finePaidYn = finePaidYn;
    }

    public long getRentalId() {
        return rentalId;
    }

    public String getMemberId() {
        return memberId;
    }

    public String getDeviceId() {
        return deviceId;
    }

    public LocalDateTime getStartTime() {
        return startTime;
    }

    public LocalDateTime getEndTime() {
        return endTime;
    }

    public Double getEndLat() {
        return endLat;
    }

    public Double getEndLng() {
        return endLng;
    }

    public Long getPaymentId() {
        return paymentId;
    }

    public Long getPaymentAmount() {
        return paymentAmount;
    }

    public String getPaymentStatus() {
        return paymentStatus;
    }

    public Long getFineId() {
        return fineId;
    }

    public String getZoneId() {
        return zoneId;
    }

    public String getZoneName() {
        return zoneName;
    }

    public Long getFineAmount() {
        return fineAmount;
    }

    public String getFinePaidYn() {
        return finePaidYn;
    }
}
