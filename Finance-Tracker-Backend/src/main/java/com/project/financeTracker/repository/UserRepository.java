package com.project.financeTracker.repository;

import com.project.financeTracker.model.User;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;

import java.util.Optional;

public interface UserRepository extends JpaRepository<User, Long> {
    @Query(value = "select * from users where phone_no = ?1", nativeQuery = true)
    Optional<User> findUserByPhoneNo(String phoneNo);


}
