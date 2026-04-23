package com.mazhai.assignmentservice.model;

import org.springframework.data.annotation.Id;
import org.springframework.data.relational.core.mapping.Table;
import org.springframework.data.relational.core.mapping.Column;

import java.time.LocalDateTime;
import java.util.UUID;

@Table("assignment_jobs")
public record AssignmentJob(
    @Id UUID id,
    @Column("title") String title,
    @Column("description") String description,
    @Column("deadline") LocalDateTime deadline,
    @Column("status") String status,
    @Column("required_skills") String requiredSkills, // JSON array
    @Column("budget") Integer budget,
    @Column("posted_by") UUID postedBy,
    @Column("assigned_to") UUID assignedTo,
    @Column("applicants") String applicants, // JSON array of user IDs
    @Column("created_at") LocalDateTime createdAt,
    @Column("updated_at") LocalDateTime updatedAt,
    @Column("complexity") String complexity,
    @Column("attachments") String attachments // JSON array of file URLs
) {
    public static AssignmentJob create(
        String title,
        String description,
        LocalDateTime deadline,
        String requiredSkills,
        Integer budget,
        UUID postedBy,
        String complexity
    ) {
        LocalDateTime now = LocalDateTime.now();
        return new AssignmentJob(
            UUID.randomUUID(),
            title,
            description,
            deadline,
            "DRAFT",
            requiredSkills,
            budget,
            postedBy,
            null,
            "[]",
            now,
            now,
            complexity,
            "[]"
        );
    }

    public AssignmentJob withStatus(String newStatus) {
        return new AssignmentJob(
            id,
            title,
            description,
            deadline,
            newStatus,
            requiredSkills,
            budget,
            postedBy,
            assignedTo,
            applicants,
            createdAt,
            LocalDateTime.now(),
            complexity,
            attachments
        );
    }

    public AssignmentJob withAssignedTo(UUID newAssignedTo) {
        return new AssignmentJob(
            id,
            title,
            description,
            deadline,
            status,
            requiredSkills,
            budget,
            postedBy,
            newAssignedTo,
            applicants,
            createdAt,
            LocalDateTime.now(),
            complexity,
            attachments
        );
    }

    public AssignmentJob withApplicant(UUID applicantId) {
        // This would need proper JSON handling in a real implementation
        return new AssignmentJob(
            id,
            title,
            description,
            deadline,
            status,
            requiredSkills,
            budget,
            postedBy,
            assignedTo,
            applicants, // Would append applicantId to JSON array
            createdAt,
            LocalDateTime.now(),
            complexity,
            attachments
        );
    }
}
