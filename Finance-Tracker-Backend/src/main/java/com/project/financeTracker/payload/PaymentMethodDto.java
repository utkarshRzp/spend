package com.project.financeTracker.payload;

import com.project.financeTracker.model.Expense;
import jakarta.persistence.*;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.time.LocalDateTime;
import java.util.List;

@Data
@NoArgsConstructor
public class PaymentMethodDto {

    private Long id;

    @NotBlank
    private String name;
}
