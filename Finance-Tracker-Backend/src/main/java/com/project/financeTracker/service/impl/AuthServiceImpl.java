package com.project.financeTracker.service.impl;

import com.project.financeTracker.config.TwilioConfig;
import com.project.financeTracker.exception.GeneralException;
import com.project.financeTracker.exception.ResourceNotFoundException;
import com.project.financeTracker.model.Otp;
import com.project.financeTracker.model.User;
import com.project.financeTracker.model.UserDetails;
import com.project.financeTracker.payload.*;
import com.project.financeTracker.repository.OtpRepository;
import com.project.financeTracker.repository.RoleRepository;
import com.project.financeTracker.repository.UserDetailsRepository;
import com.project.financeTracker.repository.UserRepository;
import com.project.financeTracker.security.JwtTokenProvider;
import com.project.financeTracker.security.PhoneNumberAuthenticationToken;
import com.project.financeTracker.service.AuthService;
import com.project.financeTracker.service.SmsService;
import com.twilio.rest.api.v2010.account.Message;
import com.twilio.type.PhoneNumber;
import jakarta.annotation.PostConstruct;
import jakarta.transaction.Transactional;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpStatus;
import org.springframework.security.authentication.AuthenticationManager;
import org.springframework.security.authentication.UsernamePasswordAuthenticationToken;
import org.springframework.security.core.Authentication;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.stereotype.Service;
import com.project.financeTracker.model.*;
import java.util.HashSet;
import java.util.Optional;
import java.util.Set;

import static com.project.financeTracker.utils.OtpUtils.generateOTP;

@Service
public class AuthServiceImpl implements AuthService {
    @Autowired
    private AuthenticationManager authenticationManager;
    @Autowired
    private UserRepository userRepository;
    @Autowired
    private RoleRepository roleRepository;
    @Autowired
    private UserDetailsRepository userDetailsRepository;
    @Autowired
    private OtpRepository otpRepository;
    @Autowired
    private JwtTokenProvider jwtTokenProvider;


    @Override
    @Transactional
    public RegisterResponse register(RegistorDto registorDto) {
        // TODO : Check if Phone Number Already Exists
//        System.out.println(registorDto.getPhoneNumber());
        boolean isRegistered = userRepository.findUserByPhoneNo(registorDto.getPhoneNumber())
                .isPresent();
        if(isRegistered) {
            return new RegisterResponse(RegisterResponseType.ALREADY_EXISTS,
                    "USER ALREADY EXISTS");
        }
        User newUser = createUserFromRegisterDetails(registorDto);

        // TODO : Make all of this transactional
        User user = userRepository.save(newUser);
        Long userId = user.getId();

        UserDetails userDetails = createUserDetailsFromRegisterDetails(userId, registorDto);

        UserDetails newUserDetailsPosted = userDetailsRepository.save(userDetails);
        // after registering we call login api from the front end

        return new RegisterResponse(RegisterResponseType.SUCCESS,
                "User Registered Successfully");
    }



    // invoked when User Enters otp
    @Override
    public String login(LoginDto loginDto) {
        // TODO : Create LoginResponse Instead of String
        // Username as phoneNumber, Password is null since we will auth using phone
        String phoneNo = loginDto.getPhoneNo();

        PhoneNumberAuthenticationToken authRequest = new PhoneNumberAuthenticationToken(phoneNo, loginDto.getOtp());
        Authentication authentication = authenticationManager.authenticate(authRequest);
        SecurityContextHolder.getContext().setAuthentication(authentication);
        String token = jwtTokenProvider.generateToken(authentication);
        // ADD AUTH TOKEN
        return token;
    }


    private User createUserFromRegisterDetails(RegistorDto registorDto) {
        User user = new User();
        user.setPhoneNo(registorDto.getPhoneNumber());

        // ADD ROLES
        Role userRole = roleRepository.findByName("ROLE_USER").get();
        user.setRole(userRole);
        System.out.println(user);
        return user;
    }
    private UserDetails createUserDetailsFromRegisterDetails(Long userId, RegistorDto registorDto) {
        UserDetails userDetails = new UserDetails();

        User user = userRepository.findById(userId).orElseThrow(() -> new ResourceNotFoundException("User", "Id", userId));
        userDetails.setUser(user);


        userDetails.setFirstName(registorDto.getFirstName());
        userDetails.setDateOfBirth(registorDto.getDateOfBirth());
        userDetails.setLastName(registorDto.getLastName());
        userDetails.setProfilePicUrl(registorDto.getProfilePicUrl());

        return userDetails;

    }

}
