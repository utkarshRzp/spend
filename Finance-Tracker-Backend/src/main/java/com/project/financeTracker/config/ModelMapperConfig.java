package com.project.financeTracker.config;

import com.project.financeTracker.exception.ResourceNotFoundException;
import com.project.financeTracker.model.*;
import com.project.financeTracker.payload.CategoryDto;
import com.project.financeTracker.payload.ExpenseDto;
import com.project.financeTracker.payload.UserDetailsDto;
import com.project.financeTracker.payload.UserDto;
import com.project.financeTracker.repository.*;
import org.modelmapper.*;
import org.modelmapper.convention.NameTokenizers;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;

@Configuration
public class ModelMapperConfig {

    @Autowired
    private UserRepository userRepository;

    @Autowired
    private CategoryRepository categoryRepository;

    @Autowired
    private PaymentMethodRepository paymentMethodRepository;

    @Autowired
    private RoleRepository roleRepository;

    @Autowired
    private UserDetailsRepository userDetailsRepository;

    @Autowired
    private ExpenseRepository expenseRepository;

    @Bean
    public ModelMapper modelMapper() {
        ModelMapper modelMapper = new ModelMapper();

        modelMapper.getConfiguration()
                .setFieldMatchingEnabled(true)
                .setFieldAccessLevel(org.modelmapper.config.Configuration.AccessLevel.PRIVATE);

        modelMapper.getConfiguration()
                .setSourceNameTokenizer(NameTokenizers.UNDERSCORE)
                .setDestinationNameTokenizer(NameTokenizers.UNDERSCORE)
                .setFieldMatchingEnabled(true)
                .setFieldAccessLevel(org.modelmapper.config.Configuration.AccessLevel.PRIVATE);


        addConvertors(modelMapper);

        addCategoryMappings(modelMapper);

        addPaymentMethodsMapping(modelMapper);

        addUserMapping(modelMapper);

        addUserDetailsMapping(modelMapper);

        addExpenseMappings(modelMapper);

        return modelMapper;
    }

    public void addConvertors(ModelMapper modelMapper) {
        Converter<Long, User> userConverter = new AbstractConverter<Long, User>() {
            @Override
            protected User convert(Long userId) {
                return userRepository.findById(userId).orElseThrow(() -> new ResourceNotFoundException("User", "Id", userId));
            }
        };

        Converter<Long, Category> categoryConverter = new AbstractConverter<Long, Category>() {
            @Override
            protected Category convert(Long categoryId) {
                return categoryRepository.findById(categoryId).orElseThrow(() -> new ResourceNotFoundException("Category", "Id", categoryId));
            }
        };

        Converter<Long, PaymentMethod> paymentMethodConverter = new AbstractConverter<Long, PaymentMethod>() {
            @Override
            protected PaymentMethod convert(Long paymentMethodId) {
                return paymentMethodRepository.findById(paymentMethodId).orElseThrow(() -> new ResourceNotFoundException("PaymentMethod", "Id", paymentMethodId));
            }
        };

        Converter<Long, Role> roleConverter = new AbstractConverter<Long, Role>() {
            @Override
            protected Role convert(Long roleId) {
                return roleRepository.findById(roleId).orElseThrow(() -> new ResourceNotFoundException("Role", "Id", roleId));
            }
        };

        Converter<Long, UserDetails> userDetailsConverter = new AbstractConverter<Long, UserDetails>() {
            @Override
            protected UserDetails convert(Long userDetailsId) {
                return userDetailsRepository.findById(userDetailsId).orElseThrow(() -> new ResourceNotFoundException("UserDetails", "Id", userDetailsId));
            }
        };

        Converter<Long, Expense> expenseConverter = new AbstractConverter<Long, Expense>() {
            @Override
            protected Expense convert(Long expenseId) {
                return expenseRepository.findById(expenseId).orElseThrow(() -> new ResourceNotFoundException("Expense", "Id", expenseId));
            }
        };


        modelMapper.addConverter(userConverter);
        modelMapper.addConverter(categoryConverter);
        modelMapper.addConverter(paymentMethodConverter);
        modelMapper.addConverter(roleConverter);
        modelMapper.addConverter(userDetailsConverter);
        modelMapper.addConverter(expenseConverter);
    }

    private void addCategoryMappings(ModelMapper modelMapper) {
        // Category to CategoryDTO

        TypeMap<Category, CategoryDto> propertyMapperCategory = modelMapper.createTypeMap(Category.class, CategoryDto.class);
        propertyMapperCategory.addMappings(
                mapper -> mapper.map(src -> src.getCreatedBy().getId(), CategoryDto :: setCreatedBy));

        propertyMapperCategory.addMappings(
                mapper -> mapper.map(src -> src.getParentCategory().getId(), CategoryDto :: setParentCategory)
        );

        // CategoryDTO to Category
        TypeMap<CategoryDto, Category> propertyMapperCategoryDto = modelMapper.createTypeMap(CategoryDto.class, Category.class);


        propertyMapperCategoryDto
                .addMappings(mapper -> mapper
                        .map(CategoryDto :: getCreatedBy, Category:: setCreatedBy));

        propertyMapperCategoryDto.addMappings(mapper -> mapper.map(CategoryDto :: getParentCategory, Category :: setParentCategory));



    }

    private void addPaymentMethodsMapping(ModelMapper modelMapper) {
        // No conversion needed

    }

    private void addUserMapping(ModelMapper modelMapper) {
        // User To DTO
        TypeMap<User, UserDto> propertyMapperUser = modelMapper.createTypeMap(User.class, UserDto.class);

        propertyMapperUser.addMappings(mapper -> mapper.map(src -> src.getUserDetails().getId(), UserDto :: setUserDetailsId));

        // Dto to User

        TypeMap<UserDto, User> propertyMapperDto = modelMapper.createTypeMap(UserDto.class, User.class);

        propertyMapperDto.addMappings(mapper -> mapper.map(UserDto::getUserDetailsId, User :: setUserDetails));

    }

    private void addUserDetailsMapping(ModelMapper modelMapper) {
        TypeMap<UserDetails, UserDetailsDto> propertyMapperUserDetails = modelMapper.createTypeMap(UserDetails.class, UserDetailsDto.class);

        propertyMapperUserDetails.addMappings(mapper -> mapper.map(src -> src.getUser().getId(), UserDetailsDto :: setUserId));

        // Dto to UserDetails

        TypeMap<UserDetailsDto, UserDetails> propertyMapperDto = modelMapper.createTypeMap(UserDetailsDto.class, UserDetails.class);

        propertyMapperDto.addMappings(mapper -> mapper.map(UserDetailsDto::getUserId, UserDetails :: setUser));
    }

    private void addExpenseMappings(ModelMapper modelMapper) {
        // Expense To DTO
        TypeMap<Expense, ExpenseDto> typeMapExpense = modelMapper.createTypeMap(Expense.class, ExpenseDto.class);

        typeMapExpense.addMappings(mapper -> mapper.map(src -> src.getUser().getId(), ExpenseDto :: setUserId));
        typeMapExpense.addMappings(mapper -> mapper.map(src -> src.getCategory().getId(), ExpenseDto :: setCategoryId));
        typeMapExpense.addMappings(mapper -> mapper.map(src -> src.getPaymentMethod().getId(), ExpenseDto :: setPaymentMethodId));

        // DTO to Expense

        TypeMap<ExpenseDto, Expense> typeMapDto = modelMapper.createTypeMap(ExpenseDto.class, Expense.class);
        typeMapDto.addMappings(mapper -> mapper.map(ExpenseDto::getUserId, Expense :: setUser));
        typeMapDto.addMappings(mapper -> mapper.map(ExpenseDto::getCategoryId, Expense :: setCategory));
        typeMapDto.addMappings(mapper -> mapper.map(ExpenseDto::getPaymentMethodId, Expense :: setPaymentMethod));

    }
}
