package com.project.financeTracker.controller;

import com.project.financeTracker.payload.PaymentMethodDto;
import com.project.financeTracker.repository.CategoryRepository;
import com.project.financeTracker.repository.PaymentMethodRepository;
import com.project.financeTracker.service.PaymentMethodService;
import jakarta.validation.Valid;
import org.modelmapper.ModelMapper;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("api/payment-methods")
public class PaymentMethodController {
    private final PaymentMethodService paymentMethodService;

    public PaymentMethodController(PaymentMethodService paymentMethodService) {
        this.paymentMethodService = paymentMethodService;
    }

    @PreAuthorize("hasRole('USER')")
    @PostMapping
    public ResponseEntity<PaymentMethodDto> createPaymentMethod(@Valid @RequestBody PaymentMethodDto paymentMethodDto) {
        return new ResponseEntity<>(paymentMethodService.createPaymentMethod(paymentMethodDto), HttpStatus.CREATED);
    }

    @PreAuthorize("hasRole('USER')")
    @GetMapping("/{id}")
    public ResponseEntity<PaymentMethodDto> getPaymentMethodById(@PathVariable(name = "id") long id) {
        return ResponseEntity.ok(paymentMethodService.getPaymentMethodById(id));
    }

    @PreAuthorize("hasRole('USER')")
    @PutMapping("/{id}")
    public ResponseEntity<PaymentMethodDto> updatePaymentMethod(@Valid @RequestBody PaymentMethodDto paymentMethodDto, @PathVariable long id) {
        PaymentMethodDto paymentMethodDtoResponsne = paymentMethodService.updatePaymentMethod(paymentMethodDto, id);
        return new ResponseEntity<>(paymentMethodDtoResponsne, HttpStatus.OK);

    }

    @PreAuthorize("hasRole('USER')")
    @DeleteMapping("/{id}")
    public ResponseEntity<String> deletePaymentMethod(@PathVariable long id) {
        paymentMethodService.deletedPaymentMethod(id);
        return new ResponseEntity<>("Payment Method Deleted Successfully", HttpStatus.OK);
    }

    @PreAuthorize("hasRole('USER')")
    @GetMapping
    public ResponseEntity<List<PaymentMethodDto>> getAllPaymentMethods() {
        List<PaymentMethodDto> paymentMethodDtoList = paymentMethodService.getAllPaymentMethods();
        return ResponseEntity.ok(paymentMethodDtoList);
    }

}
