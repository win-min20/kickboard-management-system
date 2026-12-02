package com.deu.kickboard.service;

import com.deu.kickboard.domain.Kickboard;
import com.deu.kickboard.domain.KickboardForm;
import com.deu.kickboard.domain.Member;
import com.deu.kickboard.exception.BusinessException;
import com.deu.kickboard.exception.DataAccessJdbcException;
import com.deu.kickboard.repository.KickboardRepository;
import com.deu.kickboard.repository.MemberRepository;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.Set;

@Service
public class KickboardService {
    private static final Set<String> KICKBOARD_STATUSES = Set.of("대여가능", "대여중", "정비중", "고장");

    private final KickboardRepository kickboardRepository;
    private final MemberRepository memberRepository;

    public KickboardService(KickboardRepository kickboardRepository, MemberRepository memberRepository) {
        this.kickboardRepository = kickboardRepository;
        this.memberRepository = memberRepository;
    }

    public List<Kickboard> getAvailableKickboards(String keyword, Integer minBattery) {
        return kickboardRepository.findAvailableKickboards(keyword, minBattery);
    }

    public List<Kickboard> searchKickboards(String status, String keyword) {
        return kickboardRepository.findAllKickboards(status, keyword);
    }

    public Kickboard getKickboard(String deviceId) {
        return kickboardRepository.findById(deviceId)
                .orElseThrow(() -> new BusinessException("킥보드를 찾을 수 없습니다: " + deviceId));
    }

    public List<Member> getAllMembers() {
        return memberRepository.findAllMembers();
    }

    public void registerKickboard(KickboardForm form) {
        Kickboard kickboard = toKickboard(form.getDeviceId(), form);
        try {
            kickboardRepository.insertKickboard(kickboard);
        } catch (DataAccessJdbcException e) {
            if (e.getErrorCode() == 1) {
                throw new BusinessException("이미 등록된 기기ID입니다: " + kickboard.getDeviceId(), e);
            }
            throw e;
        }
    }

    public void modifyKickboard(String deviceId, KickboardForm form) {
        Kickboard kickboard = toKickboard(deviceId, form);
        if (kickboardRepository.updateKickboard(kickboard) == 0) {
            throw new BusinessException("수정할 킥보드를 찾을 수 없습니다: " + kickboard.getDeviceId());
        }
    }

    public void removeKickboard(String deviceId) {
        try {
            if (kickboardRepository.deleteKickboard(deviceId) == 0) {
                throw new BusinessException("삭제할 킥보드를 찾을 수 없습니다: " + deviceId);
            }
        } catch (DataAccessJdbcException e) {
            if (e.getErrorCode() == 2292) {
                throw new BusinessException(
                        "대여이력·정비작업·신고관리 등에서 참조 중인 킥보드는 삭제할 수 없습니다 (ORA-02292). "
                                + "신규 등록된 미사용 킥보드만 삭제 가능합니다.", e);
            }
            throw e;
        }
    }

    private Kickboard toKickboard(String deviceId, KickboardForm form) {
        if (deviceId == null || deviceId.isBlank() || deviceId.strip().length() > 20) {
            throw new BusinessException("기기ID는 필수이며 20자 이하여야 합니다.");
        }
        String modelName = form.getModelName();
        if (modelName == null || modelName.isBlank() || modelName.strip().length() > 30) {
            throw new BusinessException("모델명은 필수이며 30자 이하여야 합니다.");
        }

        Integer batteryLevel = form.getBatteryLevel();
        if (batteryLevel == null || batteryLevel < 0 || batteryLevel > 100) {
            throw new BusinessException("배터리 잔량은 0에서 100 사이여야 합니다.");
        }
        Double formDistance = form.getCumulativeDistance();
        double distance = formDistance == null ? 0.0 : formDistance;
        if (!Double.isFinite(distance) || distance < 0) {
            throw new BusinessException("누적 주행거리는 0 이상의 수여야 합니다.");
        }

        Double latitude = form.getLatitude();
        Double longitude = form.getLongitude();
        if (latitude == null || longitude == null || !Double.isFinite(latitude) || !Double.isFinite(longitude)) {
            throw new BusinessException("유효한 위도와 경도를 입력해 주세요.");
        }
        String status = form.getStatus();
        status = status == null || status.isBlank() ? "대여가능" : status.strip();
        if (!KICKBOARD_STATUSES.contains(status)) {
            throw new BusinessException("기기상태는 대여가능, 대여중, 정비중, 고장 중 하나여야 합니다.");
        }

        return new Kickboard(deviceId.strip(), modelName.strip(), form.getManufactureDate(),
                distance, batteryLevel, latitude, longitude, status);
    }
}
