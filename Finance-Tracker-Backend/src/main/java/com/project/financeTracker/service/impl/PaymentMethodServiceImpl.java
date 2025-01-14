package com.project.financeTracker.service.impl;

import com.project.financeTracker.exception.ResourceNotFoundException;
import com.project.financeTracker.model.PaymentMethod;
import com.project.financeTracker.payload.PaymentMethodDto;
import com.project.financeTracker.repository.PaymentMethodRepository;
import com.project.financeTracker.service.PaymentMethodService;
import org.modelmapper.ModelMapper;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.stream.Collectors;

@Service
public class PaymentMethodServiceImpl implements PaymentMethodService {
    private final PaymentMethodRepository paymentMethodRepository;
    private final ModelMapper modelMapper;

    public PaymentMethodServiceImpl(PaymentMethodRepository paymentMethodRepository, ModelMapper modelMapper) {
        this.paymentMethodRepository = paymentMethodRepository;
        this.modelMapper = modelMapper;
    }

    @Override
    public PaymentMethodDto createPaymentMethod(PaymentMethodDto paymentMethodDto) {

        PaymentMethod paymentMethod = modelMapper.map(paymentMethodDto, PaymentMethod.class);
        paymentMethodRepository.save(paymentMethod);

        return modelMapper.map(paymentMethod, PaymentMethodDto.class);
    }

    @Override
    public PaymentMethodDto getPaymentMethodById(long id) {
        PaymentMethod paymentMethod = paymentMethodRepository.getReferenceById(id);
        return modelMapper.map(paymentMethod, PaymentMethodDto.class);
    }

    @Override
    public List<PaymentMethodDto> getAllPaymentMethods() {
        List<PaymentMethod> paymentMethods = paymentMethodRepository.findAll();
        return paymentMethods.stream()
                .map(paymentMethod ->  modelMapper.map(paymentMethod, PaymentMethodDto.class))
                .collect(Collectors.toList());
    }

    @Override
    public PaymentMethodDto updatePaymentMethod(PaymentMethodDto paymentMethodDto, long id) {
        PaymentMethod paymentMethod = paymentMethodRepository.findById(id)
                .orElseThrow(() -> new ResourceNotFoundException("PaymentMethod", "Id", id));
        paymentMethodDto.setId(id);
        PaymentMethod newPaymentMethod = modelMapper.map(paymentMethodDto, PaymentMethod.class);
        newPaymentMethod.setCreatedAt(paymentMethod.getCreatedAt());

        paymentMethodRepository.save(newPaymentMethod);
        return modelMapper.map(newPaymentMethod, PaymentMethodDto.class);

    }

    @Override
    public void deletedPaymentMethod(long id) {
        PaymentMethod paymentMethod = paymentMethodRepository.findById(id)
                .orElseThrow(() -> new ResourceNotFoundException("PaymentMethod", "Id", id));
        paymentMethodRepository.delete(paymentMethod);
    }
}
