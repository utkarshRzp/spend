package com.project.financeTracker.security;

import com.project.financeTracker.repository.UserRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.core.GrantedAuthority;
import org.springframework.security.core.authority.SimpleGrantedAuthority;
import org.springframework.security.core.userdetails.User;
import org.springframework.security.core.userdetails.UserDetails;
import org.springframework.security.core.userdetails.UserDetailsService;
import org.springframework.security.core.userdetails.UsernameNotFoundException;
import org.springframework.stereotype.Service;

import java.util.*;
import java.util.stream.Collectors;

@Service
public class CustomUserDetailsService implements UserDetailsService {
    private final UserRepository userRepository;

    public CustomUserDetailsService(UserRepository userRepository) {
        this.userRepository = userRepository;
    }

    @Override
    public UserDetails loadUserByUsername(String phoneNo) throws UsernameNotFoundException {
        Optional<com.project.financeTracker.model.User> user = userRepository.findUserByPhoneNo(phoneNo);
        if (user.isEmpty()) {
            throw new UsernameNotFoundException("User not found with phone number: " + phoneNo);
        }
        Set<GrantedAuthority> authorities = Collections.singleton(new SimpleGrantedAuthority(user.get().getRole().getName()));

//        System.out.println(user.get().getRoles().size());
        return new org.springframework.security.core.userdetails.User(
                user.get().getPhoneNo(),
                "",
                authorities
        );
    }
}
