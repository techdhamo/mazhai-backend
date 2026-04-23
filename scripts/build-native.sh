#!/bin/bash

# Build script for GraalVM Native Images
set -e

echo "🚀 Building Mazhai Backend Services with GraalVM Native Images..."

# Check if GraalVM is installed
if ! command -v native-image &> /dev/null; then
    echo "❌ GraalVM native-image not found. Please install GraalVM."
    exit 1
fi

# Set JAVA_HOME to GraalVM
export JAVA_HOME=$(dirname $(dirname $(which native-image)))
echo "📍 Using GraalVM at: $JAVA_HOME"

# Build all services
services=("user-service" "assignment-service" "wallet-service" "notification-service" "api-gateway")

for service in "${services[@]}"; do
    echo ""
    echo "🔨 Building $service..."
    
    cd $service
    
    # Clean and build
    ../gradlew clean build -x test
    
    # Build native image
    echo "📦 Creating native image for $service..."
    ../gradlew nativeCompile
    
    # Verify native image was created
    if [ -f "build/native/nativeCompile/$service-native" ]; then
        echo "✅ $service native image built successfully!"
        
        # Show image size
        size=$(du -h build/native/nativeCompile/$service-native | cut -f1)
        echo "📊 Image size: $size"
        
        # Test native image startup time
        echo "⏱️  Testing startup time..."
        start_time=$(date +%s%N)
        timeout 5s build/native/nativeCompile/$service-native --server.port=0 > /dev/null 2>&1 || true
        end_time=$(date +%s%N)
        startup_time=$(( (end_time - start_time) / 1000000 ))
        echo "⚡ Startup time: ${startup_time}ms"
        
    else
        echo "❌ Failed to build $service native image"
        exit 1
    fi
    
    cd ..
done

echo ""
echo "🎉 All services built successfully!"
echo ""
echo "📋 Build Summary:"
for service in "${services[@]}"; do
    if [ -f "$service/build/native/nativeCompile/$service-native" ]; then
        size=$(du -h $service/build/native/nativeCompile/$service-native | cut -f1)
        echo "✅ $service: $size"
    else
        echo "❌ $service: Failed"
    fi
done

echo ""
echo "🐳 To build Docker images:"
echo "   docker-compose build"
echo ""
echo "🚀 To run locally:"
echo "   docker-compose up -d"
echo ""
echo "⚡ To run native images directly:"
for service in "${services[@]}"; do
    echo "   ./$service/build/native/nativeCompile/$service-native"
done
