package com.deu.kickboard.domain;

import java.time.LocalDateTime;

public class RentalHistoryItem {
    private final long rentalId;
    private final String memberId;
    private final String deviceId;
    private final LocalDateTime startTime;
    private final LocalDateTime endTime;
    private final Double startLat;
    private final Double startLng;
    private final Double endLat;
    private final Double endLng;
    private final double totalDistance;
    private final Long paymentId;
    private final Long paymentAmount;
    private final String paymentMethod;
    private final String paymentStatus;
    private final Long fineId;
    private final String zoneId;
    private final Long fineAmount;
    private final String finePaidYn;

    public RentalHistoryItem(
            long rentalId,
            String memberId,
            String deviceId,
            LocalDateTime startTime,
            LocalDateTime endTime,
            Double startLat,
            Double startLng,
            Double endLat,
            Double endLng,
            double totalDistance,
            Long paymentId,
            Long paymentAmount,
            String paymentMethod,
            String paymentStatus,
            Long fineId,
            String zoneId,
            Long fineAmount,
            String finePaidYn) {
        this.rentalId = rentalId;
        this.memberId = memberId;
        this.deviceId = deviceId;
        this.startTime = startTime;
        this.endTime = endTime;
        this.startLat = startLat;
        this.startLng = startLng;
        this.endLat = endLat;
        this.endLng = endLng;
        this.totalDistance = totalDistance;
        this.paymentId = paymentId;
        this.paymentAmount = paymentAmount;
        this.paymentMethod = paymentMethod;
        this.paymentStatus = paymentStatus;
        this.fineId = fineId;
        this.zoneId = zoneId;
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

    public Double getStartLat() {
        return startLat;
    }

    public Double getStartLng() {
        return startLng;
    }

    public Double getEndLat() {
        return endLat;
    }

    public Double getEndLng() {
        return endLng;
    }

    public double getTotalDistance() {
        return totalDistance;
    }

    public Long getPaymentId() {
        return paymentId;
    }

    public Long getPaymentAmount() {
        return paymentAmount;
    }

    public String getPaymentMethod() {
        return paymentMethod;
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

    public Long getFineAmount() {
        return fineAmount;
    }

    public String getFinePaidYn() {
        return finePaidYn;
    }

    public boolean isInProgress() {
        return endTime == null;
    }

    public boolean isLegacyPrebilled() {
        return endTime == null && paymentId != null;
    }

    public boolean isReturnable() {
        return endTime == null && paymentId == null;
    }
}
