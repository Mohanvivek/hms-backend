package com.kmapps.hms.common.response;

import java.time.Instant;
import java.util.List;

import lombok.*;

@Getter
@Setter
@Builder
@AllArgsConstructor
@NoArgsConstructor
public class ErrorResponse {

    @Builder.Default
    private boolean success = false;
    private int status;
    private String message;
    private String path;
    @Builder.Default
    private Instant timestamp = Instant.now();
    private List<FieldErrorResponse> errors;
        
}
