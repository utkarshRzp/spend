package com.project.financeTracker.controller;

import com.project.financeTracker.payload.ExpenseDto;
import com.project.financeTracker.service.ExpenseService;
import jakarta.validation.Valid;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api/expense")
public class ExpenseController {
    private final ExpenseService expenseService;

    public ExpenseController(ExpenseService expenseService) {
        this.expenseService = expenseService;
    }
    @PreAuthorize("hasRole('USER')")
    @GetMapping("/{id}")
    public ResponseEntity<ExpenseDto> getExpenseById(@PathVariable long id) {
        return ResponseEntity.ok(expenseService.findExpenseById(id));
    }

    @PreAuthorize("hasRole('USER')")
    @PostMapping
    public ResponseEntity<ExpenseDto> createExpense(@Valid @RequestBody ExpenseDto expenseDto) {
        return new ResponseEntity<>(expenseService.createExpense(expenseDto), HttpStatus.CREATED);
    }

    @GetMapping("/user/{user-id}")
    public ResponseEntity<List<ExpenseDto>> getUserAllExpenses(@PathVariable(name = "user-id") long userId) {
        return ResponseEntity.ok(expenseService.findUserAllExpenses(userId));
    }

    @PreAuthorize("hasRole('USER')")
    @PutMapping("/{id}")
    public ResponseEntity<ExpenseDto> updateExpense(@Valid @RequestBody ExpenseDto expenseDto ,@PathVariable long id) {
        return ResponseEntity.ok(expenseService.updateExpense(expenseDto, id));
    }

    @PreAuthorize("hasRole('USER')")
    @DeleteMapping("/{id}")
    public ResponseEntity<String> deleteExpense(@PathVariable long id) {
        expenseService.deleteExpense(id);
        return ResponseEntity.ok("Expense Deleted Successfully");
    }

}
