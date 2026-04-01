package trip.constant;

import lombok.Getter;

import java.util.Arrays;

@Getter
public enum ResponseType {
    SUCCESS(0, "success"),

    INTERNAL_SERVER_ERROR(1, "internal server error"),

    NO_AREA_WITH_THIS_ID(1001, "there is no area with this id"),

    BAD_REQUEST(99999, "bad request");

    private final Integer code;
    private final String message;

    ResponseType(Integer code, String message) {
        this.code = code;
        this.message = message;
    }

    public static ResponseType getTypeByCode(String codeAsString) {
        return Arrays.stream(ResponseType.values())
                .filter(type -> type.getCode()
                                .equals(Integer.valueOf(codeAsString)))
                .findFirst()
                .orElseThrow();
    }
}
