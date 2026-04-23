package com.mazhai.userservice.controller;

import com.mazhai.userservice.model.User;
import com.mazhai.userservice.dto.CreateUserRequest;
import com.mazhai.userservice.dto.SwitchRoleRequest;
import com.mazhai.userservice.service.UserService;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;
import reactor.core.publisher.Flux;
import reactor.core.publisher.Mono;

import jakarta.validation.Valid;
import java.util.UUID;
import java.util.concurrent.CompletableFuture;

@RestController
@RequestMapping("/api/v1/users")
@RequiredArgsConstructor
@Slf4j
public class UserController {

    private final UserService userService;

    @PostMapping
    public Mono<ResponseEntity<User>> createUser(@Valid @RequestBody CreateUserRequest request) {
        log.info("Creating user with email: {}", request.email());
        
        return CompletableFuture.supplyAsync(() -> {
            return userService.createUser(
                request.name(),
                request.email(),
                request.currentView(),
                request.education(),
                request.experience(),
                request.bio(),
                request.location(),
                request.languages()
            );
        }).thenApply(mono -> mono.block())
        .then(user -> ResponseEntity.ok(user))
        .thenApply(Mono::just)
        .join()
        .flatMap(mono -> mono);
    }

    @GetMapping("/{userId}")
    public Mono<ResponseEntity<User>> getUserById(@PathVariable UUID userId) {
        return userService.findById(userId)
            .map(ResponseEntity::ok)
            .defaultIfEmpty(ResponseEntity.notFound().build());
    }

    @GetMapping("/email/{email}")
    public Mono<ResponseEntity<User>> getUserByEmail(@PathVariable String email) {
        return userService.findByEmail(email)
            .map(ResponseEntity::ok)
            .defaultIfEmpty(ResponseEntity.notFound().build());
    }

    @PutMapping("/{userId}/role")
    public Mono<ResponseEntity<User>> switchRole(
            @PathVariable UUID userId,
            @Valid @RequestBody SwitchRoleRequest request) {
        
        log.info("Switching role for user {} to {}", userId, request.newCurrentView());
        
        return userService.switchRole(userId, request.newCurrentView())
            .map(ResponseEntity::ok)
            .defaultIfEmpty(ResponseEntity.notFound().build());
    }

    @GetMapping
    public Flux<User> getAllUsers() {
        return userService.findAll();
    }

    @DeleteMapping("/{userId}")
    public Mono<ResponseEntity<Void>> deleteUser(@PathVariable UUID userId) {
        return userService.deleteUser(userId)
            .map(v -> ResponseEntity.ok().<Void>build())
            .defaultIfEmpty(ResponseEntity.notFound().build());
    }

    @GetMapping("/exists/{email}")
    public Mono<ResponseEntity<Boolean>> checkEmailExists(@PathVariable String email) {
        return userService.existsByEmail(email)
            .map(ResponseEntity::ok);
    }
}
