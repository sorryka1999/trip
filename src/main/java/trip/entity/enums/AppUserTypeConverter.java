package trip.entity.enums;

import org.springframework.core.convert.converter.Converter;

public class AppUserTypeConverter implements Converter<String, AppUserType> {

    @Override
    public AppUserType convert(String source) {
        try {
            return AppUserType.valueOf(source.toUpperCase());
        } catch (IllegalArgumentException e) {
            return null;
        }
    }
}
