package com.project.financeTracker.controller;

import com.project.financeTracker.payload.*;
import com.project.financeTracker.service.AuthService;
import com.project.financeTracker.service.SmsService;
import com.project.financeTracker.service.UserService;
import jakarta.validation.Valid;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("/api/auth")
public class AuthController {

    private final AuthService authService;
    private final SmsService smsService;
    private final UserService userService;

    public AuthController(AuthService authService, SmsService smsService, UserService userService) {
        this.authService = authService;
        this.smsService = smsService;
        this.userService = userService;
    }

    @PostMapping("/send-otp")
    public ResponseEntity<OtpResponseDto> sendOtp(@RequestBody OtpRequest otpRequest) {
//        OtpRequest otpRequest = new OtpRequest(null, phoneNo, "Login/Register");
        otpRequest.setOtpTask("Login/Register");
        OtpResponseDto otpResponseDto =  smsService.sendSms(otpRequest);

        if(otpResponseDto.getStatus().equals(OtpStatus.FAILED)) {
            return ResponseEntity.ok(otpResponseDto);
        }
        return ResponseEntity.ok(otpResponseDto);
    }

    @PostMapping("/login")
    public ResponseEntity<LoginResponse> login(@RequestBody LoginDto loginDto) {
        String phoneNo = loginDto.getPhoneNo();
        String enteredOtp = loginDto.getOtp();
        boolean isRegistered = userService.isPhoneNumberRegistered(phoneNo);
        OtpValidationRequest otpValidationRequest = new OtpValidationRequest(null, phoneNo, enteredOtp);
        boolean isOtpCorrect = smsService.validateOtp(otpValidationRequest);
        LoginResponse loginResponse = new LoginResponse();
        if(!isOtpCorrect) {
            loginResponse.setMessage("Wrong OTP");
            loginResponse.setLoginResponseType(LoginResponseType.INVALID_CRED);
            return ResponseEntity.ok(loginResponse);
        }

        if(!isRegistered) {
            // send registration request;
            loginResponse.setMessage("New User logged in");
            loginResponse.setLoginResponseType(LoginResponseType.NEW_USER);
            return ResponseEntity.ok(loginResponse);
        }

        String token = authService.login(loginDto);
        JWTAuthResponse jwtAuthResponse = new JWTAuthResponse();
        jwtAuthResponse.setAccessToken(token);
        loginResponse.setLoginResponseType(LoginResponseType.AUTHENTICATED);
        loginResponse.setJwtAuthResponse(jwtAuthResponse);
        loginResponse.setMessage("Logged In!!");
        return ResponseEntity.ok(loginResponse);

    }

    @PostMapping("/register")
    public ResponseEntity<RegisterResponse> register(@RequestBody @Valid  RegistorDto registorDto) {
        return ResponseEntity.ok(authService.register(registorDto));
    }
}
