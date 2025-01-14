package com.project.financeTracker.payload;

import jakarta.validation.constraints.NotBlank;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;
import org.hibernate.validator.constraints.URL;

import java.time.LocalDateTime;

@Data
@NoArgsConstructor
@AllArgsConstructor
public class RegistorDto {
    String phoneNumber;

    @NotBlank
    private String firstName;

    private String lastName;

    private LocalDateTime dateOfBirth;

    @URL
    private String profilePicUrl;

}
