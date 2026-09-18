package com.kmapps.hms.common.response;
import lombok.*;

@Getter
@Setter
@Builder
@AllArgsConstructor
@NoArgsConstructor
public class FieldErrorResponse {

    private String field;
    private String message;

}
