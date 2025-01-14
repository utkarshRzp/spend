package com.project.financeTracker.service;

import com.project.financeTracker.payload.LoginDto;
import com.project.financeTracker.payload.RegisterResponse;
import com.project.financeTracker.payload.RegistorDto;

public interface AuthService {
    RegisterResponse register(RegistorDto registorDto);
    String login(LoginDto loginDto);
}
