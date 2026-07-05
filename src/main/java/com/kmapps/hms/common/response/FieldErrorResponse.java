package com.kmapps.hms.common.response;

public class FieldErrorResponse {

    private String field;
    private String message;

    public FieldErrorResponse() {
    }

    public FieldErrorResponse(String field, String message) {
        this.field = field;
        this.message = message;
    }
    
}
