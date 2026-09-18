package com.kmapps.hms.hospital.mapper;

import org.mapstruct.Mapper;

import com.kmapps.hms.hospital.dto.HospitalRequest;
import com.kmapps.hms.hospital.dto.HospitalResponse;
import com.kmapps.hms.hospital.entity.Hospital;

@Mapper(componentModel = "spring")
public interface HospitalMapper {

    Hospital toEntity(HospitalRequest hospitalRequest);
    HospitalResponse toResponse(Hospital hospital);
}
