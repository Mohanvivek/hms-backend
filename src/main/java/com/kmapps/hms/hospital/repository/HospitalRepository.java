package com.kmapps.hms.hospital.repository;

import java.util.List;
import java.util.Optional;

import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.stereotype.Repository;

import com.kmapps.hms.hospital.entity.Hospital;

@Repository
public interface HospitalRepository extends JpaRepository<Hospital, Long> {

        Optional<Hospital> findByHospitalCode(String hospitalCode);

        @Query("SELECT h FROM Hospital h WHERE "
                        + "(:hospitalCodeList IS null OR h.hospitalCode IN :hospitalCodeList) AND "
                        + "(:hospitalName IS null OR LOWER(h.hospitalName) LIKE LOWER(CONCAT('%', CAST(:hospitalName AS string), '%'))) AND "
                        + "(:registrationNumber IS null OR LOWER(h.registrationNumber) LIKE LOWER(CONCAT('%', CAST(:registrationNumber AS string), '%'))) AND "
                        + "(:website IS null OR LOWER(h.website) LIKE LOWER(CONCAT('%', CAST(:website AS string), '%'))) AND "
                        + "(h.isActive = :isActive)")
        Page<Hospital> getHospital(List<String> hospitalCodeList, String hospitalName,
                        String registrationNumber, String website, boolean isActive, Pageable pageable);

        Long deleteByHospitalCode(String hospitalCode);
}
