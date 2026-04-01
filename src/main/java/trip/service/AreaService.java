package trip.service;

import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import trip.dto.ResponseDto;
import trip.repository.AreaRepository;

@RequiredArgsConstructor
@Service
@Transactional
public class AreaService {

    private final AreaRepository areaRepository;
    private final MapperService mapperService;

    public ResponseEntity<ResponseDto<Object>> test() {
        return ResponseEntity.ok(ResponseDto.getEmptySuccess());
    }

}
