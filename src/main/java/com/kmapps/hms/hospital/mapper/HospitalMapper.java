package com.kmapps.hms.hospital.mapper;

import org.mapstruct.BeanMapping;
import org.mapstruct.Mapper;
import org.mapstruct.MappingTarget;
import org.mapstruct.NullValuePropertyMappingStrategy;

import com.kmapps.hms.hospital.dto.HospitalRequest;
import com.kmapps.hms.hospital.dto.HospitalResponse;
import com.kmapps.hms.hospital.dto.HospitalUpdateRequest;
import com.kmapps.hms.hospital.entity.Hospital;

@Mapper(componentModel = "spring")
public interface HospitalMapper {

    Hospital toEntity(HospitalRequest hospitalRequest);

    HospitalResponse toResponse(Hospital hospital);

    @BeanMapping(nullValuePropertyMappingStrategy = NullValuePropertyMappingStrategy.IGNORE)
    void updateHospitalFromUpdateRequest(HospitalUpdateRequest hospitalUpdateRequest, @MappingTarget Hospital hospital);
}
