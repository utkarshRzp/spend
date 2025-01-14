package com.project.financeTracker.service.impl;

import com.project.financeTracker.exception.ResourceNotFoundException;
import com.project.financeTracker.model.Expense;
import com.project.financeTracker.payload.ExpenseDto;
import com.project.financeTracker.repository.ExpenseRepository;
import com.project.financeTracker.service.ExpenseService;
import org.modelmapper.ModelMapper;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.stream.Collectors;

@Service
public class ExpenseServiceImpl implements ExpenseService {
    private final ExpenseRepository expenseRepository;
    private final ModelMapper modelMapper;

    public ExpenseServiceImpl(ExpenseRepository expenseRepository, ModelMapper modelMapper) {
        this.expenseRepository = expenseRepository;
        this.modelMapper = modelMapper;
    }


    @Override
    public ExpenseDto createExpense(ExpenseDto expenseDto) {
        Expense expense = modelMapper.map(expenseDto, Expense.class);
        expenseRepository.save(expense);
        return modelMapper.map(expense, ExpenseDto.class);
    }

    @Override
    public ExpenseDto findExpenseById(Long id) {
        Expense expense = expenseRepository.findById(id).orElseThrow(() -> new ResourceNotFoundException("Expense", "Id", id));
        return modelMapper.map(expense, ExpenseDto.class);
    }

    @Override
    public List<ExpenseDto> findUserAllExpenses(Long userId) {
        List<Expense> expenseList = expenseRepository.findUserAllExpenses(userId);
        return expenseList.stream()
                .map(expense -> modelMapper.map(expense, ExpenseDto.class))
                .collect(Collectors.toList());
    }

    @Override
    public ExpenseDto updateExpense(ExpenseDto expenseDto, Long id) {
        Expense expense = expenseRepository.findById(id).orElseThrow(() -> new ResourceNotFoundException("Expense", "Id", id));

        Expense newExpense = modelMapper.map(expenseDto, Expense.class);
        newExpense.setCreatedAt(expense.getCreatedAt());
        newExpense.setId(id);

        expenseRepository.save(newExpense);
        return modelMapper.map(newExpense, ExpenseDto.class);
    }

    @Override
    public void deleteExpense(Long id) {
        Expense expense = expenseRepository.findById(id).orElseThrow(() -> new ResourceNotFoundException("Expense", "Id", id));
        expenseRepository.delete(expense);
    }
}
