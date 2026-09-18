package com.kmapps.hms.hospital.dto;

import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.Size;
import lombok.AllArgsConstructor;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
public class HospitalRequest {

    @NotBlank
    @Size(max = 10)
    private String hospitalCode;

    @NotBlank
    @Size(max = 100)
    private String hospitalName;

    @Size(max = 50)
    private String registrationNumber;

    @Size(max = 100)
    private String website;

    private boolean isActive;
}
