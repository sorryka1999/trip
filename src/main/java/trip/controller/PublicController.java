package trip.controller;

import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.http.HttpEntity;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;
import trip.constant.Endpoint;
import trip.dto.ResponseDto;
import trip.dto.chat.ChatRequestDto;
import trip.dto.chat.ChatResponseDto;
import trip.service.AiService;

import static org.springframework.http.MediaType.APPLICATION_JSON_VALUE;

@RequiredArgsConstructor
@Slf4j
@RestController
@RequestMapping(Endpoint.PUBLIC)
public class PublicController {

    private final AiService aiService;

    @PostMapping(path = "/test", produces = APPLICATION_JSON_VALUE)
    public ResponseEntity<Object> test(HttpEntity<String> httpEntity) {
        log.info(httpEntity.getBody());
        return ResponseEntity.ok(null);
    }

    @PostMapping(path = "/chat", produces = APPLICATION_JSON_VALUE)
    public ResponseEntity<ResponseDto<ChatResponseDto>> chat(
            @RequestBody @Valid ChatRequestDto dto
    ) {
        return aiService.chat(dto);
    }

}
