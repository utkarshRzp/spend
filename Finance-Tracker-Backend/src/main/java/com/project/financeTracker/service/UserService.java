package com.project.financeTracker.service;

import com.project.financeTracker.payload.UserDto;

import java.util.List;

public interface UserService {
    UserDto createUser(UserDto userDto);

    UserDto getUserById(long id);

    UserDto getUserByPhoneNo(String phoneNo);

    List<UserDto> getAllUsers();

    UserDto updateUser(UserDto userDto, long id);

    void deleteUser(long id);

    boolean isPhoneNumberRegistered(String phone);
}
