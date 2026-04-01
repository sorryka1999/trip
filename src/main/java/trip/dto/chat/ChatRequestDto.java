package trip.dto.chat;

import jakarta.validation.constraints.NotBlank;

public record ChatRequestDto(
        @NotBlank
        String request
) {}
