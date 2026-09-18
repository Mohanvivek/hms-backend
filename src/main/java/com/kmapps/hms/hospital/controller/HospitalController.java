package com.kmapps.hms.hospital.controller;

import java.lang.reflect.Array;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

import com.kmapps.hms.common.response.ApiResponse;
import com.kmapps.hms.common.utility.commonutility;
import com.kmapps.hms.hospital.dto.HospitalRequest;
import com.kmapps.hms.hospital.dto.HospitalResponse;
import com.kmapps.hms.hospital.service.HospitalService;

import jakarta.validation.Valid;

@RestController
@RequestMapping("/api/v1/hospitals")
public class HospitalController {

    @Autowired
    private HospitalService hospitalService;

    @PostMapping
    public ResponseEntity<ApiResponse<HospitalResponse>> addHospital(
            @Valid @RequestBody HospitalRequest hospitalRequest) {

        HospitalResponse hospitalResponse = hospitalService.addHospital(hospitalRequest);

        return ResponseEntity.status(HttpStatus.CREATED)
                .body(new ApiResponse<HospitalResponse>(true, "Hospital added successfully", hospitalResponse));
    }

    @GetMapping
    public ResponseEntity<ApiResponse<List<HospitalResponse>>> getHospital(
            @RequestParam(required = false) String hospitalCode,
            @RequestParam(required = false) String hospitalName,
            @RequestParam(required = false) String registrationNumber,
            @RequestParam(required = false) String website,
            @RequestParam(required = false) boolean isActive,
            @RequestParam(defaultValue = "0") int page,
            @RequestParam(defaultValue = "10") int size,
            @RequestParam(defaultValue = "asc") String order) {

        List<HospitalResponse> hospitalResponseList = hospitalService.getHospital(
                commonutility.stringListNullCheck(hospitalCode),
                commonutility.stringNullCheck(hospitalName),
                commonutility.stringNullCheck(registrationNumber),
                commonutility.stringNullCheck(website),
                isActive,
                page,
                size,
                order);

        return ResponseEntity.status(HttpStatus.OK).body(
                new ApiResponse<List<HospitalResponse>>(true, "Hospital fetched successfully", hospitalResponseList));
    }

}