package com.mazhai.userservice.dto;

import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.Pattern;

public record SwitchRoleRequest(
    @NotBlank(message = "Current view is required")
    @Pattern(regexp = "LEARNER|TUTOR", message = "Current view must be LEARNER or TUTOR")
    String newCurrentView
) {}
