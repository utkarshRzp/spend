package com.project.financeTracker.service;

import com.project.financeTracker.payload.UserDetailsDto;
import com.project.financeTracker.repository.UserDetailsRepository;

import java.util.List;

public interface UserDetailsService {

    UserDetailsDto createUserDetails(UserDetailsDto userDetailsDto);

    UserDetailsDto findUserDetailsById(Long id);

    List<UserDetailsDto> findAllUserDetails();

    UserDetailsDto updateUserDetails(UserDetailsDto userDetailsDto, Long id);

    void deleteUserDetails(Long id);

}
