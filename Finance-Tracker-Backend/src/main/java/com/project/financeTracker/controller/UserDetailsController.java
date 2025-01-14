package com.project.financeTracker.controller;

import com.project.financeTracker.payload.UserDetailsDto;
import com.project.financeTracker.service.UserDetailsService;
import jakarta.validation.Valid;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api/user-details")
public class UserDetailsController {

    private final UserDetailsService userDetailsService;

    public UserDetailsController(UserDetailsService userDetailsService) {
        this.userDetailsService = userDetailsService;
    }

    @PreAuthorize("hasRole('USER')")
    @GetMapping("/{id}")
    public ResponseEntity<UserDetailsDto> findUserDetailsById(@PathVariable long id) {
        return ResponseEntity.ok(userDetailsService.findUserDetailsById(id));
    }

    @PreAuthorize("hasRole('USER')")
    @GetMapping()
    public ResponseEntity<List<UserDetailsDto>> findAllUserDetails() {
        return ResponseEntity.ok(userDetailsService.findAllUserDetails());
    }

    @PreAuthorize("hasRole('USER')")
    @PostMapping()
    public ResponseEntity<UserDetailsDto> createUserDetails(@Valid @RequestBody UserDetailsDto userDetailsDto) {
        return new ResponseEntity<>(userDetailsService.createUserDetails(userDetailsDto), HttpStatus.CREATED);
    }

    @PreAuthorize("hasRole('USER')")
    @PutMapping("/{id}")
    public ResponseEntity<UserDetailsDto> updateUserDetails(@Valid @RequestBody UserDetailsDto userDetailsDto,@PathVariable Long id) {
        return ResponseEntity.ok(userDetailsService.updateUserDetails(userDetailsDto, id));
    }

    @PreAuthorize("hasRole('USER')")
    @DeleteMapping("/{id}")
    public ResponseEntity<String> deleteUserDetails(@PathVariable long id) {
        userDetailsService.deleteUserDetails(id);
        return ResponseEntity.ok("User Details deleted successfully");
    }
}
