package trip.exception;

import lombok.extern.slf4j.Slf4j;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.ExceptionHandler;
import org.springframework.web.bind.annotation.ResponseStatus;
import org.springframework.web.bind.annotation.RestControllerAdvice;
import trip.constant.ResponseType;
import trip.dto.ResponseDto;

@RestControllerAdvice
@Slf4j
public class GlobalExceptionHandler {

    @ExceptionHandler(CustomBadRequestException.class)
    @ResponseStatus(HttpStatus.BAD_REQUEST)
    private ResponseEntity<ResponseDto<Object>> handleCustomBadRequestException(CustomBadRequestException exception) {
        ResponseType responseType = ResponseType.getTypeByCode(exception.getMessage());
        log.error("handleCustomBadRequestException: {}", responseType.getMessage());
        return ResponseEntity.badRequest().body(
                ResponseDto.getInstance(responseType, null)
        );
    }

}
