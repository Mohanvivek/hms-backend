package com.kmapps.hms.hospital.service;

import java.util.List;

import com.kmapps.hms.hospital.dto.HospitalRequest;
import com.kmapps.hms.hospital.dto.HospitalResponse;
import com.kmapps.hms.hospital.dto.HospitalUpdateRequest;

public interface HospitalService {

    HospitalResponse addHospital(HospitalRequest hospitalRequest);

    boolean deleteHospital(String hospitalCode);

    List<HospitalResponse> getHospital(
            List<String> hospitalCodeList,
            String hospitalName,
            String registrationNumber,
            String website,
            boolean isActive,
            int page,
            int size,
            String order);

    HospitalResponse updateHospital(String hospitalCode, HospitalUpdateRequest hospitalUpdateRequest);
}
