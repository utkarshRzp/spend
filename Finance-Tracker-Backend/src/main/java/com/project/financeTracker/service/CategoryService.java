package com.project.financeTracker.service;

import com.project.financeTracker.payload.CategoryDto;
import com.project.financeTracker.repository.CategoryRepository;

import java.util.List;

public interface CategoryService {

    CategoryDto findCategoryById(Long id);

    CategoryDto createCategory(CategoryDto categoryDto);

    CategoryDto updateCategory(CategoryDto categoryDto, long id);

    void deleteCategory(Long id);

//    List<CategoryDto> getCommonCategories();
}
