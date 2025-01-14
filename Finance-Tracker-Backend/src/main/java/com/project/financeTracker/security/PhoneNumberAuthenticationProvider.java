package com.project.financeTracker.security;

import com.project.financeTracker.payload.OtpValidationRequest;
import com.project.financeTracker.service.SmsService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.authentication.AuthenticationProvider;
import org.springframework.security.core.Authentication;
import org.springframework.security.core.AuthenticationException;
import org.springframework.security.core.userdetails.User;
import org.springframework.security.core.userdetails.UserDetails;
import org.springframework.security.core.userdetails.UserDetailsService;
import org.springframework.security.core.userdetails.UsernameNotFoundException;
import org.springframework.stereotype.Component;

import java.util.Collections;

@Component
public class PhoneNumberAuthenticationProvider implements AuthenticationProvider {

    @Autowired
    private UserDetailsService userDetailsService;

    @Autowired
    private SmsService smsService;

    @Override
    public Authentication authenticate(Authentication authentication) throws AuthenticationException {
        String phoneNumber = authentication.getName();
        String verificationCode = (String) authentication.getCredentials();

        boolean isOtpValid = smsService.validateOtp(new OtpValidationRequest(null, phoneNumber, verificationCode));
        if (isOtpValid) {
            UserDetails userDetails = userDetailsService.loadUserByUsername(phoneNumber);
            System.out.println(userDetails);
            return new PhoneNumberAuthenticationToken(phoneNumber, userDetails.getAuthorities());
        } else {
            throw new UsernameNotFoundException("Invalid verification code");
        }
    }

    @Override
    public boolean supports(Class<?> authentication) {
        return PhoneNumberAuthenticationToken.class.isAssignableFrom(authentication);
    }
}
