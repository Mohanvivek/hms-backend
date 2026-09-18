package com.kmapps.hms.common.dto;

import java.time.Instant;

import lombok.Getter;
import lombok.Setter;

@Getter
@Setter
public class BaseDto {

    private Integer version;

    private Instant createdAt;

    private Long createdBy;

    private Instant updatedAt;

    private Long updatedBy;

    private Instant deletedAt;

    private Long deletedBy;
}
