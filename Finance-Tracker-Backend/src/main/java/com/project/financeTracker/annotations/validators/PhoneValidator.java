package com.project.financeTracker.annotations.validators;

import com.project.financeTracker.annotations.Phone;
import jakarta.validation.ConstraintValidator;
import jakarta.validation.ConstraintValidatorContext;

import java.util.regex.Pattern;

public class PhoneValidator implements ConstraintValidator<Phone,String> {
    private static final String PHONE_PATTERN = "^[+]?[(]?[0-9]{1,4}[)]?[-\\s./0-9]*$";
    private final Pattern pattern = Pattern.compile(PHONE_PATTERN);
    @Override
    public void initialize(Phone constraintAnnotation) {
        ConstraintValidator.super.initialize(constraintAnnotation);
    }

    @Override
    public boolean isValid(String phoneField, ConstraintValidatorContext constraintValidatorContext) {
        if(phoneField == null || phoneField.isEmpty()) {
            return false;
        }
        return pattern.matcher(phoneField).matches();
    }
}
