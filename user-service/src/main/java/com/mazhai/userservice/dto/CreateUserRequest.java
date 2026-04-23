package com.mazhai.userservice.dto;

import jakarta.validation.constraints.Email;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.Size;

public record CreateUserRequest(
    @NotBlank(message = "Name is required")
    @Size(max = 100, message = "Name must be less than 100 characters")
    String name,
    
    @NotBlank(message = "Email is required")
    @Email(message = "Invalid email format")
    String email,
    
    @NotBlank(message = "Current view is required")
    String currentView,
    
    @NotBlank(message = "Education is required")
    String education,
    
    @NotBlank(message = "Experience is required")
    String experience,
    
    String bio,
    
    String location,
    
    String languages
) {}
