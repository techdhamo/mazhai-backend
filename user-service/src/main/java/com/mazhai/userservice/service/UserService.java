package com.mazhai.userservice.service;

import com.mazhai.userservice.model.User;
import com.mazhai.userservice.model.Profile;
import com.mazhai.userservice.repository.UserRepository;
import com.mazhai.userservice.repository.ProfileRepository;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import reactor.core.publisher.Flux;
import reactor.core.publisher.Mono;

import java.util.UUID;
import java.util.concurrent.CompletableFuture;
import java.util.concurrent.Executor;

@Service
@RequiredArgsConstructor
@Slf4j
public class UserService {

    private final UserRepository userRepository;
    private final ProfileRepository profileRepository;
    private final Executor virtualThreadExecutor;

    @Transactional
    public Mono<User> createUser(String name, String email, String currentView, 
                                String education, String experience, String bio, 
                                String location, String languages) {
        
        return CompletableFuture.supplyAsync(() -> {
            // Create profile first
            Profile profile = Profile.create(education, experience, bio, location, languages);
            UUID profileId = profileRepository.save(profile).block().id();
            
            // Create user with profile reference
            User user = User.create(name, email, currentView, UUID.randomUUID(), profileId);
            return userRepository.save(user).block();
        }, virtualThreadExecutor).thenApply(Mono::just).join().flatMap(mono -> mono);
    }

    public Mono<User> findByEmail(String email) {
        return userRepository.findByEmail(email);
    }

    public Mono<User> findById(UUID userId) {
        return userRepository.findById(userId);
    }

    @Transactional
    public Mono<User> switchRole(UUID userId, String newCurrentView) {
        return userRepository.findById(userId)
            .flatMap(user -> {
                User updatedUser = user.withCurrentView(newCurrentView);
                log.info("Switched role for user {} to {}", userId, newCurrentView);
                return userRepository.save(updatedUser);
            });
    }

    public Flux<User> findAll() {
        return userRepository.findAll();
    }

    @Transactional
    public Mono<Void> deleteUser(UUID userId) {
        return userRepository.findById(userId)
            .flatMap(user -> {
                // Delete associated profile
                return profileRepository.deleteById(user.profileId())
                    .then(userRepository.deleteById(userId));
            });
    }

    public Mono<Boolean> existsByEmail(String email) {
        return userRepository.existsByEmail(email);
    }

    @Transactional
    public Mono<User> updateProfile(UUID userId, Profile updatedProfile) {
        return userRepository.findById(userId)
            .flatMap(user -> {
                // Update profile
                return profileRepository.save(updatedProfile)
                    .then(Mono.just(user));
            });
    }
}
