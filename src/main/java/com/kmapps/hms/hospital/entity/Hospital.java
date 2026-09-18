package com.kmapps.hms.hospital.entity;

import com.kmapps.hms.common.entity.BaseEntity;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.Table;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor

@Entity
@Table(name = "hospital")
public class Hospital extends BaseEntity {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(name = "hospital_code")
    private String hospitalCode;

    @Column(name = "hospital_name")
    private String hospitalName;

    @Column(name = "registration_number")
    private String registrationNumber;

    @Column
    private String website;

    @Column(name = "is_active")
    private boolean isActive;

}
