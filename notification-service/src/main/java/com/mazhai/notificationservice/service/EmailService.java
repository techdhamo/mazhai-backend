package com.mazhai.notificationservice.service;

import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.mail.SimpleMailMessage;
import org.springframework.mail.javamail.JavaMailSender;
import org.springframework.mail.javamail.MimeMessageHelper;
import org.springframework.scheduling.annotation.Async;
import org.springframework.stereotype.Service;
import org.thymeleaf.TemplateEngine;
import org.thymeleaf.context.Context;

import jakarta.mail.MessagingException;
import jakarta.mail.internet.MimeMessage;
import java.util.Map;
import java.util.concurrent.CompletableFuture;
import java.util.concurrent.Executor;

@Service
@RequiredArgsConstructor
@Slf4j
public class EmailService {

    private final JavaMailSender mailSender;
    private final TemplateEngine templateEngine;
    private final Executor virtualThreadExecutor;

    @Value("${spring.mail.username}")
    private String fromEmail;

    @Value("${app.frontend.url:http://localhost:8082}")
    private String frontendUrl;

    /**
     * Send simple text email using virtual threads
     */
    @Async
    public CompletableFuture<Void> sendSimpleEmail(String to, String subject, String text) {
        return CompletableFuture.supplyAsync(() -> {
            try {
                SimpleMailMessage message = new SimpleMailMessage();
                message.setFrom(fromEmail);
                message.setTo(to);
                message.setSubject(subject);
                message.setText(text);
                
                mailSender.send(message);
                log.info("Simple email sent successfully to: {}", to);
                return null;
            } catch (Exception e) {
                log.error("Failed to send simple email to: {}", to, e);
                throw new RuntimeException("Failed to send email", e);
            }
        }, virtualThreadExecutor);
    }

    /**
     * Send HTML email with template using virtual threads
     */
    @Async
    public CompletableFuture<Void> sendHtmlEmail(String to, String subject, String templateName, Map<String, Object> variables) {
        return CompletableFuture.supplyAsync(() -> {
            try {
                MimeMessage message = mailSender.createMimeMessage();
                MimeMessageHelper helper = new MimeMessageHelper(message, true, "UTF-8");
                
                helper.setFrom(fromEmail);
                helper.setTo(to);
                helper.setSubject(subject);
                
                // Process template
                Context context = new Context();
                context.setVariables(variables);
                context.setVariable("frontendUrl", frontendUrl);
                
                String htmlContent = templateEngine.process(templateName, context);
                helper.setText(htmlContent, true);
                
                mailSender.send(message);
                log.info("HTML email sent successfully to: {} with template: {}", to, templateName);
                return null;
            } catch (MessagingException e) {
                log.error("Failed to send HTML email to: {} with template: {}", to, templateName, e);
                throw new RuntimeException("Failed to send HTML email", e);
            }
        }, virtualThreadExecutor);
    }

    /**
     * Send welcome email
     */
    public CompletableFuture<Void> sendWelcomeEmail(String to, String userName, String userId) {
        Map<String, Object> variables = Map.of(
            "userName", userName,
            "userId", userId,
            "subject", "Welcome to Mazhai!"
        );
        
        return sendHtmlEmail(to, "Welcome to Mazhai - Start Your Learning Journey!", "welcome", variables);
    }

    /**
     * Send assignment created notification
     */
    public CompletableFuture<Void> sendAssignmentCreatedEmail(String to, String assignmentTitle, String assignmentId) {
        Map<String, Object> variables = Map.of(
            "assignmentTitle", assignmentTitle,
            "assignmentId", assignmentId,
            "subject", "New Assignment Posted!"
        );
        
        return sendHtmlEmail(to, "New Assignment Posted on Mazhai!", "assignment-created", variables);
    }

    /**
     * Send assignment assigned notification
     */
    public CompletableFuture<Void> sendAssignmentAssignedEmail(String to, String assignmentTitle, String tutorName) {
        Map<String, Object> variables = Map.of(
            "assignmentTitle", assignmentTitle,
            "tutorName", tutorName,
            "subject", "Assignment Assigned!"
        );
        
        return sendHtmlEmail(to, "Your Assignment Has Been Assigned!", "assignment-assigned", variables);
    }

    /**
     * Send assignment completed notification
     */
    public CompletableFuture<Void> sendAssignmentCompletedEmail(String to, String assignmentTitle, String learnerName) {
        Map<String, Object> variables = Map.of(
            "assignmentTitle", assignmentTitle,
            "learnerName", learnerName,
            "subject", "Assignment Completed!"
        );
        
        return sendHtmlEmail(to, "Assignment Completed Successfully!", "assignment-completed", variables);
    }

    /**
     * Send payment processed notification
     */
    public CompletableFuture<Void> sendPaymentProcessedEmail(String to, double amount, String transactionType, String assignmentTitle) {
        Map<String, Object> variables = Map.of(
            "amount", amount,
            "transactionType", transactionType,
            "assignmentTitle", assignmentTitle,
            "subject", "Payment Processed!"
        );
        
        return sendHtmlEmail(to, "Payment Processed - Mazhai", "payment-processed", variables);
    }

    /**
     * Send role switched notification
     */
    public CompletableFuture<Void> sendRoleSwitchedEmail(String to, String newRole, String userName) {
        Map<String, Object> variables = Map.of(
            "newRole", newRole,
            "userName", userName,
            "subject", "Role Updated!"
        );
        
        return sendHtmlEmail(to, "Your Role Has Been Updated!", "role-switched", variables);
    }

    /**
     * Send test email for configuration verification
     */
    public CompletableFuture<Void> sendTestEmail(String to) {
        Map<String, Object> variables = Map.of(
            "testMessage", "This is a test email from Mazhai Backend API",
            "timestamp", java.time.LocalDateTime.now().toString(),
            "subject", "Test Email"
        );
        
        return sendHtmlEmail(to, "Mazhai Backend - Test Email", "test", variables);
    }

    /**
     * Send bulk emails using virtual threads for high performance
     */
    public CompletableFuture<Void> sendBulkEmails(java.util.List<String> recipients, String subject, String templateName, Map<String, Object> variables) {
        return CompletableFuture.allOf(
            recipients.stream()
                .map(to -> sendHtmlEmail(to, subject, templateName, variables))
                .toArray(CompletableFuture[]::new)
        ).thenRun(() -> log.info("Bulk emails sent successfully to {} recipients", recipients.size()));
    }

    /**
     * Test email configuration
     */
    public boolean testEmailConfiguration() {
        try {
            SimpleMailMessage message = new SimpleMailMessage();
            message.setFrom(fromEmail);
            message.setTo(fromEmail); // Send to self for testing
            message.setSubject("Configuration Test");
            message.setText("Email configuration test successful!");
            
            mailSender.send(message);
            log.info("Email configuration test successful");
            return true;
        } catch (Exception e) {
            log.error("Email configuration test failed", e);
            return false;
        }
    }
}
