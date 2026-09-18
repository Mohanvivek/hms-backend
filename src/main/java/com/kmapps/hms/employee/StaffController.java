package com.kmapps.hms.employee;

import org.springframework.web.bind.annotation.*;

import com.kmapps.hms.common.exception.ResourceNotFoundException;

@RestController
@RequestMapping("staff")
public class StaffController {
    @GetMapping("getStaff")
    public void getStaff() {
        try{ 
            throw new ResourceNotFoundException("I am Expection") ;
        }catch(Exception ex){
            throw new ResourceNotFoundException("I am Expection") ;
        }
       
        
    }
}
