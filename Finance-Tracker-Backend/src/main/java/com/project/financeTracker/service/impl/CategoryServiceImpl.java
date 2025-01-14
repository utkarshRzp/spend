package com.project.financeTracker.service.impl;

import com.project.financeTracker.exception.ResourceNotFoundException;
import com.project.financeTracker.model.Category;
import com.project.financeTracker.model.User;
import com.project.financeTracker.payload.CategoryDto;
import com.project.financeTracker.repository.CategoryRepository;
import com.project.financeTracker.repository.UserRepository;
import com.project.financeTracker.service.CategoryService;
import org.modelmapper.ModelMapper;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.Optional;
import java.util.stream.Collectors;

@Service
public class CategoryServiceImpl implements CategoryService {
    private final CategoryRepository categoryRepository;
    private final ModelMapper modelMapper;


    public CategoryServiceImpl(CategoryRepository categoryRepository, ModelMapper modelMapper) {
        this.modelMapper = modelMapper;
        this.categoryRepository = categoryRepository;
    }

    @Override
    public CategoryDto findCategoryById(Long id) {
        Category category = categoryRepository.findById(id).orElseThrow(() -> new ResourceNotFoundException("Category", "Id", id));
        return modelMapper.map(category, CategoryDto.class);
    }

    @Override
    public CategoryDto createCategory(CategoryDto categoryDto) {
        Category category = modelMapper.map(categoryDto, Category.class);
        categoryRepository.save(category);
        return modelMapper.map(category, CategoryDto.class);
    }

    @Override
    public CategoryDto updateCategory(CategoryDto categoryDto, long categoryId) {
        Category category = categoryRepository.findById(categoryId).orElseThrow(
                () -> new ResourceNotFoundException("Category", "Id", categoryId)
        );
        categoryDto.setId(categoryId);
        Category newCategory = modelMapper.map(categoryDto, Category.class);
        newCategory.setCreatedAt(category.getCreatedAt());
        categoryRepository.save(newCategory);
        return categoryDto;
    }

    @Override
    public void deleteCategory(Long id) {
        Category category = categoryRepository.findById(id).orElseThrow(() -> new ResourceNotFoundException("Category", "Id", id));
        categoryRepository.delete(category);
    }

//    @Override
//    public List<CategoryDto> getCommonCategories() {
//        List<Category> category = categoryRepository.findByAdminCreated();
//        return category.stream()
//                .map(categoryRef -> modelMapper.map(categoryRef, CategoryDto.class))
//                .collect(Collectors.toList());
//    }
}
