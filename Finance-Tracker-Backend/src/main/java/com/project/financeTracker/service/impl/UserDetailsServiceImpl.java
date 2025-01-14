package com.project.financeTracker.service.impl;

import com.project.financeTracker.exception.ResourceNotFoundException;
import com.project.financeTracker.model.UserDetails;
import com.project.financeTracker.payload.UserDetailsDto;
import com.project.financeTracker.repository.UserDetailsRepository;
import com.project.financeTracker.service.UserDetailsService;
import org.modelmapper.ModelMapper;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.stream.Collectors;

@Service
public class UserDetailsServiceImpl implements UserDetailsService{
    private final UserDetailsRepository userDetailsRepository;
    private final ModelMapper modelMapper;

    public UserDetailsServiceImpl(UserDetailsRepository userDetailsRepository, ModelMapper modelMapper) {
        this.userDetailsRepository = userDetailsRepository;
        this.modelMapper = modelMapper;
    }

    @Override
    public UserDetailsDto createUserDetails(UserDetailsDto userDetailsDto) {
        UserDetails userDetails = modelMapper.map(userDetailsDto, UserDetails.class);
        userDetailsRepository.save(userDetails);
        return modelMapper.map(userDetails, UserDetailsDto.class);
    }

    @Override
    public UserDetailsDto findUserDetailsById(Long id) {
        UserDetails userDetails = userDetailsRepository.findById(id).orElseThrow(() -> new ResourceNotFoundException("UserDetails", "Id", id));
        return modelMapper.map(userDetails, UserDetailsDto.class);
    }

    @Override
    public List<UserDetailsDto> findAllUserDetails() {
        List<UserDetails> userDetailsList = userDetailsRepository.findAll();
        return userDetailsList.stream().map(userDetails -> modelMapper
                .map(userDetails, UserDetailsDto.class))
                .collect(Collectors.toList());

    }

    @Override
    public UserDetailsDto updateUserDetails(UserDetailsDto userDetailsDto, Long id) {
        UserDetails userDetails = userDetailsRepository.findById(id).orElseThrow(() -> new ResourceNotFoundException("UserDetails", "Id", id));

        UserDetails newUserDetails = modelMapper.map(userDetailsDto, UserDetails.class);

        newUserDetails.setId(id);
        newUserDetails.setCreatedAt(userDetails.getCreatedAt());

        userDetailsRepository.save(newUserDetails);
        return modelMapper.map(newUserDetails, UserDetailsDto.class);


    }

    @Override
    public void deleteUserDetails(Long id) {
        UserDetails userDetails = userDetailsRepository.findById(id).orElseThrow(() -> new ResourceNotFoundException("UserDetails", "Id", id));
        userDetailsRepository.delete(userDetails);
    }
}
