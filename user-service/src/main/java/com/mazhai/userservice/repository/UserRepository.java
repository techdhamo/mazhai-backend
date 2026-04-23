package com.mazhai.userservice.repository;

import com.mazhai.userservice.model.User;
import org.springframework.data.r2dbc.repository.R2dbcRepository;
import org.springframework.stereotype.Repository;

import java.util.UUID;

@Repository
public interface UserRepository extends R2dbcRepository<User, UUID> {
    
    User findByEmail(String email);
    
    boolean existsByEmail(String email);
    
    void deleteByEmail(String email);
}
