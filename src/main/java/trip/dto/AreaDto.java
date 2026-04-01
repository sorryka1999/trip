package trip.dto;

import jakarta.validation.constraints.NotNull;

public record AreaDto(
        @NotNull
        Long id,
        String areaName,
        Double latitude,
        Double longitude
) {}
