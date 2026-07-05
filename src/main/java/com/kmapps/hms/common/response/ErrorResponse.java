package com.kmapps.hms.common.response;

import java.time.Instant;
import java.util.List;

import lombok.Data;

@Data
public class ErrorResponse {

    private Boolean success;
    private int status;
    private String message;
    private String path;
    private Instant timestamp;
    private List<FieldErrorResponse> errors;
        
    public ErrorResponse() {
        this.success = false;
        this.timestamp = Instant.now();
    }
}
