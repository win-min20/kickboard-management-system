package com.deu.kickboard.domain;

import java.time.LocalDate;

public class Kickboard {
    private final String deviceId;
    private final String modelName;
    private final LocalDate manufactureDate;
    private final double cumulativeDistance;
    private final int batteryLevel;
    private final double latitude;
    private final double longitude;
    private final String status;

    public Kickboard(
            String deviceId,
            String modelName,
            LocalDate manufactureDate,
            double cumulativeDistance,
            int batteryLevel,
            double latitude,
            double longitude,
            String status) {
        this.deviceId = deviceId;
        this.modelName = modelName;
        this.manufactureDate = manufactureDate;
        this.cumulativeDistance = cumulativeDistance;
        this.batteryLevel = batteryLevel;
        this.latitude = latitude;
        this.longitude = longitude;
        this.status = status;
    }

    public String getDeviceId() {
        return deviceId;
    }

    public String getModelName() {
        return modelName;
    }

    public LocalDate getManufactureDate() {
        return manufactureDate;
    }

    public double getCumulativeDistance() {
        return cumulativeDistance;
    }

    public int getBatteryLevel() {
        return batteryLevel;
    }

    public double getLatitude() {
        return latitude;
    }

    public double getLongitude() {
        return longitude;
    }

    public String getStatus() {
        return status;
    }
}
