package com.project.financeTracker.service;

import com.project.financeTracker.config.TwilioConfig;
import com.project.financeTracker.payload.OtpRequest;
import com.project.financeTracker.payload.OtpResponseDto;
import com.project.financeTracker.payload.OtpValidationRequest;

public interface SmsService {

    public OtpResponseDto sendSms(OtpRequest otpRequest);

    public Boolean validateOtp(OtpValidationRequest otpValidationRequest);
}
