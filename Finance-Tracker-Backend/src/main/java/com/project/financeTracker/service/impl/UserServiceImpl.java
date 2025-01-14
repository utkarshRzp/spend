package com.project.financeTracker.service.impl;

import com.project.financeTracker.exception.ResourceNotFoundException;
import com.project.financeTracker.model.User;
import com.project.financeTracker.payload.UserDto;
import com.project.financeTracker.repository.UserRepository;
import com.project.financeTracker.service.UserService;
import org.modelmapper.ModelMapper;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.stream.Collectors;

@Service
public class UserServiceImpl implements UserService {
    private final UserRepository userRepository;
    private final ModelMapper modelMapper;

    public UserServiceImpl(UserRepository userRepository, ModelMapper modelMapper) {
        this.userRepository = userRepository;
        this.modelMapper = modelMapper;
    }

    @Override
    public UserDto createUser(UserDto userDto) {
        User user = modelMapper.map(userDto, User.class);
        userRepository.save(user);
        return modelMapper.map(user, UserDto.class);
    }

    @Override
    public UserDto getUserById(long id) {
        User user = userRepository.findById(id).orElseThrow(() -> new ResourceNotFoundException("User", "Id", id));
        return modelMapper.map(user, UserDto.class);
    }

    @Override
    public UserDto getUserByPhoneNo(String phoneNo) {
        User user = userRepository.findUserByPhoneNo(phoneNo)
                .orElseThrow(() -> new ResourceNotFoundException("User not found with phone number : " + phoneNo ));
        return modelMapper.map(user, UserDto.class);
    }

    @Override
    public List<UserDto> getAllUsers() {
        List<User> userList =  userRepository.findAll();
        return userList.stream()
                .map(user -> modelMapper.map(user, UserDto.class))
                .collect(Collectors.toList());

    }

    @Override
    public UserDto updateUser(UserDto userDto, long id) {
        User user = userRepository.findById(id).orElseThrow(() -> new ResourceNotFoundException("User", "Id", id));
        userDto.setId(id);
        User updatedUser = modelMapper.map(userDto, User.class);
        updatedUser.setCreatedAt(user.getCreatedAt());
        userRepository.save(updatedUser);
        return modelMapper.map(updatedUser, UserDto.class);
    }

    @Override
    public void deleteUser(long id) {
        User user = userRepository.findById(id).orElseThrow(() -> new ResourceNotFoundException("User", "Id", id));
        userRepository.delete(user);

    }

    @Override
    public boolean isPhoneNumberRegistered(String phoneNo) {
        return userRepository.findUserByPhoneNo(phoneNo).isPresent();
    }
}
