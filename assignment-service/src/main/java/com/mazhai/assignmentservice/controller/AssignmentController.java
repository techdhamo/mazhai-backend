package com.mazhai.assignmentservice.controller;

import com.mazhai.assignmentservice.model.AssignmentJob;
import com.mazhai.assignmentservice.dto.CreateAssignmentRequest;
import com.mazhai.assignmentservice.dto.UpdateStatusRequest;
import com.mazhai.assignmentservice.service.AssignmentService;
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
@RequestMapping("/api/v1/assignments")
@RequiredArgsConstructor
@Slf4j
public class AssignmentController {

    private final AssignmentService assignmentService;

    @PostMapping
    public Mono<ResponseEntity<AssignmentJob>> createAssignment(@Valid @RequestBody CreateAssignmentRequest request) {
        log.info("Creating assignment: {}", request.title());
        
        return CompletableFuture.supplyAsync(() -> {
            return assignmentService.createAssignment(
                request.title(),
                request.description(),
                request.deadline(),
                request.requiredSkills(),
                request.budget(),
                request.postedBy(),
                request.complexity()
            );
        }).thenApply(mono -> mono.block())
        .then(assignment -> ResponseEntity.ok(assignment))
        .thenApply(Mono::just)
        .join()
        .flatMap(mono -> mono);
    }

    @GetMapping("/{assignmentId}")
    public Mono<ResponseEntity<AssignmentJob>> getAssignmentById(@PathVariable UUID assignmentId) {
        return assignmentService.findById(assignmentId)
            .map(ResponseEntity::ok)
            .defaultIfEmpty(ResponseEntity.notFound().build());
    }

    @GetMapping
    public Flux<AssignmentJob> getAllAssignments(
            @RequestParam(defaultValue = "POSTED") String status,
            @RequestParam(defaultValue = "0") int page,
            @RequestParam(defaultValue = "20") int size) {
        
        return assignmentService.findByStatus(status, page, size);
    }

    @GetMapping("/user/{userId}")
    public Flux<AssignmentJob> getAssignmentsByUser(
            @PathVariable UUID userId,
            @RequestParam(defaultValue = "POSTED") String status) {
        
        return assignmentService.findByPostedBy(userId, status);
    }

    @PutMapping("/{assignmentId}/status")
    public Mono<ResponseEntity<AssignmentJob>> updateStatus(
            @PathVariable UUID assignmentId,
            @Valid @RequestBody UpdateStatusRequest request) {
        
        log.info("Updating status for assignment {} to {}", assignmentId, request.newStatus());
        
        return assignmentService.updateStatus(assignmentId, request.newStatus())
            .map(ResponseEntity::ok)
            .defaultIfEmpty(ResponseEntity.notFound().build());
    }

    @PostMapping("/{assignmentId}/apply")
    public Mono<ResponseEntity<AssignmentJob>> applyToAssignment(
            @PathVariable UUID assignmentId,
            @RequestParam UUID tutorId) {
        
        log.info("Tutor {} applying to assignment {}", tutorId, assignmentId);
        
        return assignmentService.applyToAssignment(assignmentId, tutorId)
            .map(ResponseEntity::ok)
            .defaultIfEmpty(ResponseEntity.notFound().build());
    }

    @PostMapping("/{assignmentId}/assign")
    public Mono<ResponseEntity<AssignmentJob>> assignToTutor(
            @PathVariable UUID assignmentId,
            @RequestParam UUID tutorId) {
        
        log.info("Assigning assignment {} to tutor {}", assignmentId, tutorId);
        
        return assignmentService.assignToTutor(assignmentId, tutorId)
            .map(ResponseEntity::ok)
            .defaultIfEmpty(ResponseEntity.notFound().build());
    }

    @DeleteMapping("/{assignmentId}")
    public Mono<ResponseEntity<Void>> deleteAssignment(@PathVariable UUID assignmentId) {
        return assignmentService.deleteAssignment(assignmentId)
            .map(v -> ResponseEntity.ok().<Void>build())
            .defaultIfEmpty(ResponseEntity.notFound().build());
    }
}
