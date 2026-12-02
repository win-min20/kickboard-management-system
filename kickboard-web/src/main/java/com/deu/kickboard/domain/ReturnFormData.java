package com.deu.kickboard.domain;

import java.util.List;

public class ReturnFormData {
    private final RentalHistoryItem rental;
    private final List<NoParkingZone> zones;

    public ReturnFormData(RentalHistoryItem rental, List<NoParkingZone> zones) {
        this.rental = rental;
        this.zones = List.copyOf(zones);
    }

    public RentalHistoryItem getRental() {
        return rental;
    }

    public List<NoParkingZone> getZones() {
        return zones;
    }
}
