package com.project.financeTracker.repository;

import com.project.financeTracker.model.Category;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;

import java.util.List;


public interface CategoryRepository extends JpaRepository<Category, Long> {
//    @Query("SELECT c FROM Category c WHERE c.createdBy = (SELECT u.id FROM User u WHERE u.username = 'ADMIN')")
//    List<Category> findByAdminCreated();
}
