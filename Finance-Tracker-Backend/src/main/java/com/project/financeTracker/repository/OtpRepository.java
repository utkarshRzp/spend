package com.project.financeTracker.repository;

import com.project.financeTracker.model.Otp;
import com.project.financeTracker.model.User;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;

import java.util.Optional;

public interface OtpRepository extends JpaRepository<Otp, String> {
    @Query(value = "select otp_number from finance_tracker.otp where phone_number = ?1", nativeQuery = true)
    Optional<String> findOTPByPhoneNo(String phoneNo);
}
