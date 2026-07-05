package com.kmapps.hms.employee;

import org.springframework.web.bind.annotation.*;

@RestController
@RequestMapping("staff")
public class StaffController {
    @GetMapping("getStaff")
    public String getStaff() {
        return "Staff Controller";
    }
}
