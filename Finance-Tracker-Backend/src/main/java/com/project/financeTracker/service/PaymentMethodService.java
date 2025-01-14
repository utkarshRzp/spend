package com.project.financeTracker.service;

import com.project.financeTracker.model.PaymentMethod;
import com.project.financeTracker.payload.PaymentMethodDto;

import java.util.List;

public interface PaymentMethodService {

    PaymentMethodDto createPaymentMethod(PaymentMethodDto paymentMethodDto);

    PaymentMethodDto getPaymentMethodById(long id);

    List<PaymentMethodDto> getAllPaymentMethods();

    PaymentMethodDto updatePaymentMethod(PaymentMethodDto paymentMethodDto, long id);

    void deletedPaymentMethod(long id);

}
