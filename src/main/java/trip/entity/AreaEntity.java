package trip.entity;

import jakarta.persistence.*;
import lombok.AllArgsConstructor;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Entity
@Table(name = "app_user")
public class AreaEntity {

    @Id
    @SequenceGenerator(name = "app_user_id_generator", sequenceName = "app_user_id_seq", allocationSize = 1)
    @GeneratedValue(generator = "app_user_id_generator")
    private Long id;

    @Column(name = "area_name")
    private String areaName;

    private Double latitude;
    private Double longitude;

}
