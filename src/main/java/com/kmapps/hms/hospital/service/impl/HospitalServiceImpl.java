package com.kmapps.hms.hospital.service.impl;

import java.util.List;
import java.util.stream.Collectors;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Pageable;
import org.springframework.data.domain.Sort;
import org.springframework.stereotype.Service;

import com.kmapps.hms.common.exception.DuplicateResourceException;
import com.kmapps.hms.common.exception.ResourceNotFoundException;
import com.kmapps.hms.hospital.dto.HospitalRequest;
import com.kmapps.hms.hospital.dto.HospitalResponse;
import com.kmapps.hms.hospital.dto.HospitalUpdateRequest;
import com.kmapps.hms.hospital.entity.Hospital;
import com.kmapps.hms.hospital.mapper.HospitalMapper;
import com.kmapps.hms.hospital.repository.HospitalRepository;
import com.kmapps.hms.hospital.service.HospitalService;

import jakarta.transaction.Transactional;

@Transactional
@Service
public class HospitalServiceImpl implements HospitalService {

    @Autowired
    private HospitalRepository hospitalRepository;

    @Autowired
    private HospitalMapper hospitalMapper;

    @Override
    public HospitalResponse addHospital(HospitalRequest hospitalRequest) {

        Hospital hospital = hospitalMapper.toEntity(hospitalRequest);
        hospitalRepository.findByHospitalCode(hospital.getHospitalCode()).ifPresent(existingHospital -> {
            throw new DuplicateResourceException(
                    "Hospital with code " + hospital.getHospitalCode() + " already exists");
        });

        Hospital savedHospital = hospitalRepository.save(hospital);
        return hospitalMapper.toResponse(savedHospital);

    }

    @Transactional
    public HospitalResponse updateHospital(String hospitalCode, HospitalUpdateRequest hospitalUpdateRequest) {
        Hospital hospital = hospitalRepository.findByHospitalCode(hospitalCode)
                .orElseThrow(() -> new ResourceNotFoundException(
                        "Hospital with code " + hospitalCode + " not found"));
        hospitalMapper.updateHospitalFromUpdateRequest(hospitalUpdateRequest, hospital);
        Hospital updatedHospital = hospitalRepository.save(hospital);

        return hospitalMapper.toResponse(updatedHospital);
    }

    @Override
    public boolean deleteHospital(String hospitalCode) {
        hospitalRepository.findByHospitalCode(hospitalCode)
                .orElseThrow(() -> new ResourceNotFoundException(
                        "Hospital with code " + hospitalCode + " not found"));
        Long deletedCount = hospitalRepository.deleteByHospitalCode(hospitalCode);
        return deletedCount > 0;
    }

    @Override
    public List<HospitalResponse> getHospital(
            List<String> hospitalCodeList,
            String hospitalName,
            String registrationNumber,
            String website,
            boolean isActive,
            int page,
            int size,
            String order) {

        Sort.Direction direction = "desc".equalsIgnoreCase(order)
                ? Sort.Direction.DESC
                : Sort.Direction.ASC;

        Pageable pageable = PageRequest.of(
                page,
                size,
                Sort.by(direction, "hospitalName"));

        Page<Hospital> hospitals = hospitalRepository.getHospital(hospitalCodeList, hospitalName, registrationNumber,
                website, isActive, pageable);
        return hospitals.stream().map(hospitalMapper::toResponse).collect(Collectors.toList());

    }

}
