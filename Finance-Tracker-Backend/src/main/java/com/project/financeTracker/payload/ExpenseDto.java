package com.project.financeTracker.payload;

import com.project.financeTracker.model.Category;
import com.project.financeTracker.model.PaymentMethod;
import com.project.financeTracker.model.User;
import jakarta.persistence.*;
import jakarta.validation.constraints.NotNull;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.sql.Timestamp;
import java.time.LocalDateTime;

@Data
@NoArgsConstructor
public class ExpenseDto {

    private Long id;

    @NotNull
    private Long userId;

    private double amount;

    private Long categoryId;

    private String description;

    private Long paymentMethodId;

    private int splitCount = 1;

    private boolean isRecurring = false;

    private String expenseTimestamp;

}
