package com.project.financeTracker.repository;

import com.project.financeTracker.model.Expense;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;

import java.util.List;

public interface ExpenseRepository extends JpaRepository<Expense, Long> {
    @Query(value = "SELECT * FROM expense where user_id = ?1",nativeQuery = true)
    List<Expense> findUserAllExpenses(Long userId);

}
