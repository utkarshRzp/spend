package com.project.financeTracker.repository;

import com.project.financeTracker.model.Category;
import com.project.financeTracker.model.Role;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;

import java.util.List;
import java.util.Optional;

public interface RoleRepository extends JpaRepository<Role, Long> {
    @Query(value = "select * from roles where name = ?1", nativeQuery = true)
    Optional<Role> findByName(String name);
}
