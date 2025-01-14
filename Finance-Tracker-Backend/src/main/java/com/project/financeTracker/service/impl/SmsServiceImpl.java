package com.project.financeTracker.service.impl;

import com.project.financeTracker.config.TwilioConfig;
import com.project.financeTracker.model.Otp;
import com.project.financeTracker.payload.OtpRequest;
import com.project.financeTracker.payload.OtpResponseDto;
import com.project.financeTracker.payload.OtpStatus;
import com.project.financeTracker.payload.OtpValidationRequest;
import com.project.financeTracker.repository.OtpRepository;
import com.project.financeTracker.service.SmsService;
import com.twilio.Twilio;
import com.twilio.rest.api.v2010.account.Message;
import com.twilio.type.PhoneNumber;
import jakarta.annotation.PostConstruct;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.text.DecimalFormat;
import java.time.LocalDateTime;
import java.util.Optional;
import java.util.Random;

@Service
public class SmsServiceImpl implements SmsService {

    @Autowired
    private TwilioConfig twilioConfig;

    private OtpRepository otpRepository;

    @PostConstruct
    public void setup() {
        Twilio.init(twilioConfig.getAccountSid(), twilioConfig.getAuthToken());
    }

    public SmsServiceImpl(OtpRepository otpRepository) {
        this.otpRepository = otpRepository;
    }

    @Override
    public OtpResponseDto sendSms(OtpRequest otpRequest) {
        OtpResponseDto otpResponseDto = null;
        try {
            PhoneNumber to = new PhoneNumber(otpRequest.getPhoneNumber());//to
            PhoneNumber from = new PhoneNumber(twilioConfig.getPhoneNumber()); // from
            String otp = generateOTP();
            String otpMessage = "Dear Customer , Your otp is  " + otp + " for login to Finance Tracker App. Thank You.";
            Message message = Message
                    .creator(to, from,
                            otpMessage)
                    .create();
//            otpMap.put(otpRequest.getUsername(), otp);

            Otp currOtp = new Otp(otpRequest.getPhoneNumber(), otp, null, LocalDateTime.now());
            otpRepository.save(currOtp);

            otpResponseDto = new OtpResponseDto(OtpStatus.DELIVERED, otpMessage);
        } catch (Exception e) {
            otpResponseDto = new OtpResponseDto(OtpStatus.FAILED, e.getMessage());
        }
        return otpResponseDto;
    }

    @Override
    public Boolean validateOtp(OtpValidationRequest otpValidationRequest) {
        Optional<Otp> otp = otpRepository.findById(otpValidationRequest.getPhoneNumber());
        return otp.isPresent() && otp.get().getOtpNumber().equals(otpValidationRequest.getOtpNumber());
    }

    private String generateOTP() {
        return new DecimalFormat("000000")
                .format(new Random().nextInt(999999));
    }
}
