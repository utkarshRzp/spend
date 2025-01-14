package com.project.financeTracker.service;

import com.project.financeTracker.payload.ExpenseDto;

import java.util.List;

public interface ExpenseService {

    ExpenseDto createExpense(ExpenseDto expenseDto);

    ExpenseDto findExpenseById(Long id);

    List<ExpenseDto> findUserAllExpenses(Long userId);

    ExpenseDto updateExpense(ExpenseDto expenseDto, Long id);

    void deleteExpense(Long id);

}
