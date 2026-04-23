package com.mazhai.userservice.model;

import org.springframework.data.annotation.Id;
import org.springframework.data.relational.core.mapping.Table;
import org.springframework.data.relational.core.mapping.Column;

import java.time.LocalDateTime;
import java.util.UUID;

@Table("profiles")
public record Profile(
    @Id UUID id,
    @Column("intro_video_url") String introVideoUrl,
    @Column("education") String education,
    @Column("experience") String experience,
    @Column("rating") Double rating,
    @Column("total_jobs") Integer totalJobs,
    @Column("completed_jobs") Integer completedJobs,
    @Column("bio") String bio,
    @Column("location") String location,
    @Column("languages") String languages, // JSON array
    @Column("hourly_rate") Integer hourlyRate,
    @Column("availability") String availability, // ENUM
    @Column("created_at") LocalDateTime createdAt,
    @Column("updated_at") LocalDateTime updatedAt
) {
    public static Profile create(
        String education,
        String experience,
        String bio,
        String location,
        String languages
    ) {
        LocalDateTime now = LocalDateTime.now();
        return new Profile(
            UUID.randomUUID(),
            null,
            education,
            experience,
            0.0,
            0,
            0,
            bio,
            location,
            languages,
            null,
            "AVAILABLE",
            now,
            now
        );
    }

    public Profile withRating(Double newRating) {
        return new Profile(
            id,
            introVideoUrl,
            education,
            experience,
            newRating,
            totalJobs,
            completedJobs,
            bio,
            location,
            languages,
            hourlyRate,
            availability,
            createdAt,
            LocalDateTime.now()
        );
    }

    public Profile withJobCompleted() {
        return new Profile(
            id,
            introVideoUrl,
            education,
            experience,
            rating,
            totalJobs + 1,
            completedJobs + 1,
            bio,
            location,
            languages,
            hourlyRate,
            availability,
            createdAt,
            LocalDateTime.now()
        );
    }
}
