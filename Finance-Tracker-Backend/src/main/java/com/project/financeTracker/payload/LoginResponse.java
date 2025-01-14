package com.project.financeTracker.payload;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@NoArgsConstructor
@AllArgsConstructor
public class LoginResponse {

    LoginResponseType loginResponseType;
    JWTAuthResponse jwtAuthResponse;
    String message;

}
