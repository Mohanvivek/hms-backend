package com.kmapps.hms.hospital.dto;

import java.time.Instant;
import com.kmapps.hms.common.dto.BaseDto;

import jakarta.persistence.Column;
import lombok.AllArgsConstructor;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
public class HospitalResponse extends BaseDto {

    private Long id;

    private String hospitalCode;

    private String hospitalName;

    private String registrationNumber;

    private String website;

    private boolean isActive;

}
