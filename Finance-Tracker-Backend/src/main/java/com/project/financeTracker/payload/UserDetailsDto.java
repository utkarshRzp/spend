package com.project.financeTracker.payload;

import com.project.financeTracker.model.User;
import jakarta.persistence.*;
import jakarta.validation.constraints.NotBlank;
import lombok.Data;
import lombok.NoArgsConstructor;
import org.hibernate.validator.constraints.URL;

import java.time.LocalDate;
import java.time.LocalDateTime;


@Data
@NoArgsConstructor
public class UserDetailsDto {

    private Long id;

    @NotBlank
    private String firstName;

    private String lastName;

    private LocalDateTime dateOfBirth;

    @URL
    private String profilePicUrl;

    private Long userId;


}
