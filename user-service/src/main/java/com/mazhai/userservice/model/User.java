package com.mazhai.userservice.model;

import org.springframework.data.annotation.Id;
import org.springframework.data.relational.core.mapping.Table;
import org.springframework.data.relational.core.mapping.Column;

import java.time.LocalDateTime;
import java.util.UUID;

@Table("users")
public record User(
    @Id UUID id,
    @Column("name") String name,
    @Column("email") String email,
    @Column("current_view") String currentView,
    @Column("wallet_id") UUID walletId,
    @Column("profile_id") UUID profileId,
    @Column("created_at") LocalDateTime createdAt,
    @Column("updated_at") LocalDateTime updatedAt
) {
    public static User create(String name, String email, String currentView, UUID walletId, UUID profileId) {
        LocalDateTime now = LocalDateTime.now();
        return new User(
            UUID.randomUUID(),
            name,
            email,
            currentView,
            walletId,
            profileId,
            now,
            now
        );
    }

    public User withCurrentView(String newCurrentView) {
        return new User(
            id,
            name,
            email,
            newCurrentView,
            walletId,
            profileId,
            createdAt,
            LocalDateTime.now()
        );
    }
}
