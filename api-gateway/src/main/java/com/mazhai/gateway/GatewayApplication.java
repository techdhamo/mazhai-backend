package com.mazhai.gateway;

import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.cloud.gateway.route.RouteLocator;
import org.springframework.cloud.gateway.route.builder.RouteLocatorBuilder;
import org.springframework.context.annotation.Bean;

@SpringBootApplication
public class GatewayApplication {

    public static void main(String[] args) {
        SpringApplication.run(GatewayApplication.class, args);
    }

    @Bean
    public RouteLocator customRouteLocator(RouteLocatorBuilder builder) {
        return builder.routes()
            // User Service Routes
            .route("user-service", r -> r
                .path("/api/v1/users/**")
                .filters(f -> f
                    .circuitBreaker(config -> config.setName("user-service-circuit"))
                    .retry(retryConfig -> retryConfig.setRetries(3))
                    .requestRateLimiter(config -> config.setRateLimit(100))
                )
                .uri("http://user-service:8081"))
            
            // Assignment Service Routes
            .route("assignment-service", r -> r
                .path("/api/v1/assignments/**")
                .filters(f -> f
                    .circuitBreaker(config -> config.setName("assignment-service-circuit"))
                    .retry(retryConfig -> retryConfig.setRetries(3))
                    .requestRateLimiter(config -> config.setRateLimit(200))
                )
                .uri("http://assignment-service:8082"))
            
            // Wallet Service Routes
            .route("wallet-service", r -> r
                .path("/api/v1/wallets/**")
                .filters(f -> f
                    .circuitBreaker(config -> config.setName("wallet-service-circuit"))
                    .retry(retryConfig -> retryConfig.setRetries(3))
                    .requestRateLimiter(config -> config.setRateLimit(150))
                )
                .uri("http://wallet-service:8083"))
            
            // Notification Service Routes
            .route("notification-service", r -> r
                .path("/api/v1/notifications/**")
                .filters(f -> f
                    .circuitBreaker(config -> config.setName("notification-service-circuit"))
                    .retry(retryConfig -> retryConfig.setRetries(3))
                    .requestRateLimiter(config -> config.setRateLimit(300))
                )
                .uri("http://notification-service:8084"))
            
            // Health Check Routes
            .route("health-checks", r -> r
                .path("/actuator/health")
                .filters(f -> f
                    .rewritePath("/actuator/health/(?<segment>.*)", "/actuator/health")
                )
                .uri("http://user-service:8081"))
            
            .build();
    }
}
