package com.project.financeTracker.controller;

import com.project.financeTracker.model.Otp;
import com.project.financeTracker.payload.OtpRequest;
import com.project.financeTracker.payload.OtpResponseDto;
import com.project.financeTracker.payload.OtpValidationRequest;
import com.project.financeTracker.service.SmsService;
import org.springframework.http.ResponseEntity;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("/api/otp")
public class OtpController {

    private SmsService smsService;

    public OtpController(SmsService smsService) {
        this.smsService = smsService;
    }

    @PreAuthorize("hasRole('USER')")
    @PostMapping("/validate")
    public ResponseEntity<Boolean> validateOtp(@RequestBody OtpValidationRequest otpValidationRequest) {
        return ResponseEntity.ok(smsService.validateOtp(otpValidationRequest));
    }

    @PreAuthorize("hasRole('USER')")
    @PostMapping("/generate")
    public ResponseEntity<Boolean> generateOtp(@RequestBody OtpRequest otpRequest) {
        OtpResponseDto otpResponseDto = smsService.sendSms(otpRequest);
        boolean isDelivered = otpResponseDto.getStatus().name().equals("DELIVERED");
        return ResponseEntity.ok(isDelivered);
    }
}
