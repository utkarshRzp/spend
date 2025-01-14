package com.project.financeTracker.payload;

import com.project.financeTracker.model.Category;
import com.project.financeTracker.model.Expense;
import com.project.financeTracker.model.User;
import jakarta.persistence.*;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.time.LocalDateTime;
import java.util.List;

@Data
@NoArgsConstructor
public class CategoryDto {
    @Id
    private Long id;

    @NotBlank
    private String name;

    private Long createdBy;

    private Long parentCategory;


}
