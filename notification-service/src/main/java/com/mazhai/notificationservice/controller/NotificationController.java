package com.mazhai.notificationservice.controller;

import com.mazhai.notificationservice.service.EmailService;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.Map;
import java.util.concurrent.CompletableFuture;

@RestController
@RequestMapping("/api/v1/notifications")
@RequiredArgsConstructor
@Slf4j
public class NotificationController {

    private final EmailService emailService;

    /**
     * Send test email to verify SMTP configuration
     */
    @PostMapping("/test-email")
    public CompletableFuture<ResponseEntity<Map<String, Object>>> sendTestEmail(@RequestParam String to) {
        log.info("Sending test email to: {}", to);
        
        return emailService.sendTestEmail(to)
            .thenApply(v -> ResponseEntity.ok(Map.of(
                "message", "Test email sent successfully",
                "to", to,
                "timestamp", System.currentTimeMillis()
            )))
            .exceptionally(throwable -> {
                log.error("Failed to send test email", throwable);
                return ResponseEntity.badRequest().body(Map.of(
                    "error", "Failed to send test email",
                    "message", throwable.getMessage(),
                    "timestamp", System.currentTimeMillis()
                ));
            });
    }

    /**
     * Send welcome email
     */
    @PostMapping("/welcome")
    public CompletableFuture<ResponseEntity<Map<String, Object>>> sendWelcomeEmail(
            @RequestParam String to,
            @RequestParam String userName,
            @RequestParam String userId) {
        
        log.info("Sending welcome email to: {} for user: {}", to, userName);
        
        return emailService.sendWelcomeEmail(to, userName, userId)
            .thenApply(v -> ResponseEntity.ok(Map.of(
                "message", "Welcome email sent successfully",
                "to", to,
                "userName", userName,
                "timestamp", System.currentTimeMillis()
            )))
            .exceptionally(throwable -> {
                log.error("Failed to send welcome email", throwable);
                return ResponseEntity.badRequest().body(Map.of(
                    "error", "Failed to send welcome email",
                    "message", throwable.getMessage()
                ));
            });
    }

    /**
     * Send assignment created notification
     */
    @PostMapping("/assignment-created")
    public CompletableFuture<ResponseEntity<Map<String, Object>>> sendAssignmentCreatedEmail(
            @RequestParam String to,
            @RequestParam String assignmentTitle,
            @RequestParam String assignmentId) {
        
        log.info("Sending assignment created email to: {} for assignment: {}", to, assignmentTitle);
        
        return emailService.sendAssignmentCreatedEmail(to, assignmentTitle, assignmentId)
            .thenApply(v -> ResponseEntity.ok(Map.of(
                "message", "Assignment created notification sent",
                "to", to,
                "assignmentTitle", assignmentTitle,
                "assignmentId", assignmentId
            )))
            .exceptionally(throwable -> {
                log.error("Failed to send assignment created email", throwable);
                return ResponseEntity.badRequest().body(Map.of(
                    "error", "Failed to send assignment created email",
                    "message", throwable.getMessage()
                ));
            });
    }

    /**
     * Send payment processed notification
     */
    @PostMapping("/payment-processed")
    public CompletableFuture<ResponseEntity<Map<String, Object>>> sendPaymentProcessedEmail(
            @RequestParam String to,
            @RequestParam double amount,
            @RequestParam String transactionType,
            @RequestParam(required = false) String assignmentTitle) {
        
        log.info("Sending payment processed email to: {} for amount: {} ({})", to, amount, transactionType);
        
        return emailService.sendPaymentProcessedEmail(to, amount, transactionType, assignmentTitle)
            .thenApply(v -> ResponseEntity.ok(Map.of(
                "message", "Payment processed notification sent",
                "to", to,
                "amount", amount,
                "transactionType", transactionType,
                "assignmentTitle", assignmentTitle
            )))
            .exceptionally(throwable -> {
                log.error("Failed to send payment processed email", throwable);
                return ResponseEntity.badRequest().body(Map.of(
                    "error", "Failed to send payment processed email",
                    "message", throwable.getMessage()
                ));
            });
    }

    /**
     * Send role switched notification
     */
    @PostMapping("/role-switched")
    public CompletableFuture<ResponseEntity<Map<String, Object>>> sendRoleSwitchedEmail(
            @RequestParam String to,
            @RequestParam String newRole,
            @RequestParam String userName) {
        
        log.info("Sending role switched email to: {} for new role: {}", to, newRole);
        
        return emailService.sendRoleSwitchedEmail(to, newRole, userName)
            .thenApply(v -> ResponseEntity.ok(Map.of(
                "message", "Role switched notification sent",
                "to", to,
                "newRole", newRole,
                "userName", userName
            )))
            .exceptionally(throwable -> {
                log.error("Failed to send role switched email", throwable);
                return ResponseEntity.badRequest().body(Map.of(
                    "error", "Failed to send role switched email",
                    "message", throwable.getMessage()
                ));
            });
    }

    /**
     * Test email configuration
     */
    @GetMapping("/test-configuration")
    public ResponseEntity<Map<String, Object>> testEmailConfiguration() {
        boolean isConfigured = emailService.testEmailConfiguration();
        
        return ResponseEntity.ok(Map.of(
            "configured", isConfigured,
            "message", isConfigured ? "Email configuration is working" : "Email configuration test failed",
            "timestamp", System.currentTimeMillis()
        ));
    }

    /**
     * Send bulk emails (for testing load)
     */
    @PostMapping("/bulk-send")
    public CompletableFuture<ResponseEntity<Map<String, Object>>> sendBulkEmails(
            @RequestBody java.util.List<String> recipients,
            @RequestParam String subject,
            @RequestParam String templateName) {
        
        log.info("Sending bulk emails to {} recipients", recipients.size());
        
        Map<String, Object> variables = Map.of(
            "bulkMessage", "This is a bulk email test",
            "timestamp", java.time.LocalDateTime.now().toString()
        );
        
        return emailService.sendBulkEmails(recipients, subject, templateName, variables)
            .thenApply(v -> ResponseEntity.ok(Map.of(
                "message", "Bulk emails sent successfully",
                "recipientCount", recipients.size(),
                "subject", subject,
                "template", templateName
            )))
            .exceptionally(throwable -> {
                log.error("Failed to send bulk emails", throwable);
                return ResponseEntity.badRequest().body(Map.of(
                    "error", "Failed to send bulk emails",
                    "message", throwable.getMessage()
                ));
            });
    }

    /**
     * Health check with email service status
     */
    @GetMapping("/health/email")
    public ResponseEntity<Map<String, Object>> emailHealthCheck() {
        boolean emailHealthy = emailService.testEmailConfiguration();
        
        return ResponseEntity.ok(Map.of(
            "status", emailHealthy ? "UP" : "DOWN",
            "emailService", emailHealthy ? "healthy" : "unhealthy",
            "timestamp", System.currentTimeMillis()
        ));
    }
}
