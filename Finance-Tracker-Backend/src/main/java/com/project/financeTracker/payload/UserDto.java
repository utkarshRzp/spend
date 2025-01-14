package com.project.financeTracker.payload;

import com.project.financeTracker.annotations.Phone;
import com.project.financeTracker.model.Category;
import com.project.financeTracker.model.Expense;
import com.project.financeTracker.model.Role;
import com.project.financeTracker.model.UserDetails;
import jakarta.validation.constraints.Size;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.time.LocalDateTime;
import java.util.List;
import java.util.Set;

@Data
@NoArgsConstructor
public class UserDto {

    private Long id;

    private String username;

//    @Size(min = 8, message = "Password must contains 8 characters")
    private String password;

//    @Phone
    private String phoneNo;

    private Long userDetailsId;

}
