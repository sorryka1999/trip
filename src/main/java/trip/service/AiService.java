package trip.service;

import lombok.RequiredArgsConstructor;
import org.springframework.ai.chat.client.ChatClient;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Service;
import trip.dto.ResponseDto;
import trip.dto.chat.ChatRequestDto;
import trip.dto.chat.ChatResponseDto;

@RequiredArgsConstructor
@Service
public class AiService {

    private final ChatClient chatClient;

    public ResponseEntity<ResponseDto<ChatResponseDto>> chat(ChatRequestDto dto) {
        String response = chatClient.prompt()
                .user(dto.request())
                .call()
                .content();

        return ResponseEntity.ok(ResponseDto.getSuccess(
                new ChatResponseDto(response)
        ));
    }

}
