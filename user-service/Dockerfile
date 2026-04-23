# Build stage
FROM ghcr.io/graalvm/native-image-community:21 AS builder

WORKDIR /app
COPY gradle .
COPY settings.gradle .
COPY build.gradle .

COPY user-service/build.gradle ./user-service/
COPY user-service/src ./user-service/src

# Build the application
RUN cd user-service && ../gradlew build -x test

# Create native image
FROM ghcr.io/graalvm/native-image-community:21 AS runtime

WORKDIR /app

# Copy the native image
COPY --from=builder /app/user-service/build/native/nativeCompile/user-service-native /app/user-service

# Expose port
EXPOSE 8081

# Health check
HEALTHCHECK --interval=30s --timeout=3s --start-period=5s --retries=3 \
  CMD curl -f http://localhost:8081/actuator/health || exit 1

# Run the application
CMD ["./user-service"]
