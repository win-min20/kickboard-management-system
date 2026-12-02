package com.deu.kickboard.domain;

import java.time.LocalDateTime;

public class Report {
    private final long reportId;
    private final String memberId;
    private final String deviceId;
    private final String reportType;
    private final String content;
    private final String status;
    private final LocalDateTime reportedAt;
    private final int photoCount;

    public Report(
            long reportId,
            String memberId,
            String deviceId,
            String reportType,
            String content,
            String status,
            LocalDateTime reportedAt,
            int photoCount) {
        this.reportId = reportId;
        this.memberId = memberId;
        this.deviceId = deviceId;
        this.reportType = reportType;
        this.content = content;
        this.status = status;
        this.reportedAt = reportedAt;
        this.photoCount = photoCount;
    }

    public long getReportId() {
        return reportId;
    }

    public String getMemberId() {
        return memberId;
    }

    public String getDeviceId() {
        return deviceId;
    }

    public String getReportType() {
        return reportType;
    }

    public String getContent() {
        return content;
    }

    public String getStatus() {
        return status;
    }

    public LocalDateTime getReportedAt() {
        return reportedAt;
    }

    public int getPhotoCount() {
        return photoCount;
    }
}
