package trip.service;

import org.mapstruct.Mapper;
import trip.dto.AreaDto;
import trip.entity.AreaEntity;

@Mapper(componentModel = "spring")
public interface MapperService {

    AreaDto mapUserEntityToDto(AreaEntity entity);

}
