package com.deu.kickboard.domain;

public class NoParkingZone {
    private final String zoneId;
    private final String zoneName;
    private final double centerLat;
    private final double centerLng;
    private final double radius;
    private final String riskLevel;
    private final long baseFine;

    public NoParkingZone(
            String zoneId,
            String zoneName,
            double centerLat,
            double centerLng,
            double radius,
            String riskLevel,
            long baseFine) {
        this.zoneId = zoneId;
        this.zoneName = zoneName;
        this.centerLat = centerLat;
        this.centerLng = centerLng;
        this.radius = radius;
        this.riskLevel = riskLevel;
        this.baseFine = baseFine;
    }

    public String getZoneId() {
        return zoneId;
    }

    public String getZoneName() {
        return zoneName;
    }

    public double getCenterLat() {
        return centerLat;
    }

    public double getCenterLng() {
        return centerLng;
    }

    public double getRadius() {
        return radius;
    }

    public String getRiskLevel() {
        return riskLevel;
    }

    public long getBaseFine() {
        return baseFine;
    }
}
