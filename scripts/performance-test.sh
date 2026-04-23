#!/bin/bash

# Performance testing script for Mazhai Backend Services
set -e

echo "🚀 Running Performance Tests for Mazhai Backend..."

# Check if required tools are installed
if ! command -v curl &> /dev/null; then
    echo "❌ curl not found. Please install curl."
    exit 1
fi

if ! command -v ab &> /dev/null; then
    echo "❌ Apache Bench (ab) not found. Please install apache2-utils."
    exit 1
fi

# Configuration
BASE_URL="http://localhost:8080"
USER_SERVICE_URL="http://localhost:8081"
ASSIGNMENT_SERVICE_URL="http://localhost:8082"
WALLET_SERVICE_URL="http://localhost:8083"
NOTIFICATION_SERVICE_URL="http://localhost:8084"

CONCURRENT_CONNECTIONS=100
REQUESTS_PER_CONNECTION=50
TOTAL_REQUESTS=$((CONCURRENT_CONNECTIONS * REQUESTS_PER_CONNECTION))

echo "📊 Test Configuration:"
echo "   Base URL: $BASE_URL"
echo "   Concurrent Connections: $CONCURRENT_CONNECTIONS"
echo "   Requests per Connection: $REQUESTS_PER_CONNECTION"
echo "   Total Requests: $TOTAL_REQUESTS"
echo ""

# Function to run performance test
run_test() {
    local test_name=$1
    local url=$2
    local method=${3:-"GET"}
    local data=${4:-""}
    
    echo "🔍 Running $test_name..."
    
    if [ -n "$data" ]; then
        # POST request with data
        ab -n $TOTAL_REQUESTS -c $CONCURRENT_CONNECTIONS -p <(echo "$data") -T "application/json" -m $method "$url"
    else
        # GET request
        ab -n $TOTAL_REQUESTS -c $CONCURRENT_CONNECTIONS "$url"
    fi
    
    echo ""
}

# Function to check service health
check_health() {
    local service_name=$1
    local url=$2
    
    echo "🏥 Checking $service_name health..."
    if curl -f -s "$url/actuator/health" > /dev/null; then
        echo "✅ $service_name is healthy"
        return 0
    else
        echo "❌ $service_name is not responding"
        return 1
    fi
}

# Check all services are running
echo "🔍 Checking Service Health..."
services_healthy=true

if ! check_health "API Gateway" "$BASE_URL"; then
    services_healthy=false
fi

if ! check_health "User Service" "$USER_SERVICE_URL"; then
    services_healthy=false
fi

if ! check_health "Assignment Service" "$ASSIGNMENT_SERVICE_URL"; then
    services_healthy=false
fi

if ! check_health "Wallet Service" "$WALLET_SERVICE_URL"; then
    services_healthy=false
fi

if ! check_health "Notification Service" "$NOTIFICATION_SERVICE_URL"; then
    services_healthy=false
fi

if [ "$services_healthy" = false ]; then
    echo ""
    echo "❌ Some services are not healthy. Please start all services before running performance tests."
    echo "   Run: docker-compose up -d"
    exit 1
fi

echo ""
echo "✅ All services are healthy!"
echo ""

# Test data
USER_DATA='{
    "name": "Performance Test User",
    "email": "perf-test@example.com",
    "currentView": "LEARNER",
    "education": "B.S. Computer Science",
    "experience": "5+ years development",
    "bio": "Performance testing user",
    "location": "San Francisco, CA",
    "languages": "[\"English\"]"
}'

ASSIGNMENT_DATA='{
    "title": "Performance Test Assignment",
    "description": "Assignment created for performance testing",
    "deadline": "2024-12-31T23:59:59Z",
    "requiredSkills": "[\"Java\", \"Spring Boot\"]",
    "budget": 100,
    "postedBy": "test-user-uuid",
    "complexity": "MEDIUM"
}'

# Run performance tests
echo "🧪 Starting Performance Tests..."
echo ""

# Test 1: User Service - Health Check
run_test "User Service Health Check" "$USER_SERVICE_URL/actuator/health"

# Test 2: User Service - Get All Users
run_test "User Service - Get All Users" "$USER_SERVICE_URL/api/v1/users"

# Test 3: User Service - Create User
run_test "User Service - Create User" "$USER_SERVICE_URL/api/v1/users" "POST" "$USER_DATA"

# Test 4: Assignment Service - Health Check
run_test "Assignment Service Health Check" "$ASSIGNMENT_SERVICE_URL/actuator/health"

# Test 5: Assignment Service - Get All Assignments
run_test "Assignment Service - Get All Assignments" "$ASSIGNMENT_SERVICE_URL/api/v1/assignments"

# Test 6: Assignment Service - Create Assignment
run_test "Assignment Service - Create Assignment" "$ASSIGNMENT_SERVICE_URL/api/v1/assignments" "POST" "$ASSIGNMENT_DATA"

# Test 7: Wallet Service - Health Check
run_test "Wallet Service Health Check" "$WALLET_SERVICE_URL/actuator/health"

# Test 8: Notification Service - Health Check
run_test "Notification Service Health Check" "$NOTIFICATION_SERVICE_URL/actuator/health"

# Test 9: API Gateway - Health Check
run_test "API Gateway Health Check" "$BASE_URL/actuator/health"

echo "🎉 Performance Tests Completed!"
echo ""
echo "📊 Results Summary:"
echo "   - All tests completed with $CONCURRENT_CONNECTIONS concurrent connections"
echo "   - Each test processed $TOTAL_REQUESTS total requests"
echo "   - Check the output above for detailed metrics (RPS, response times, etc.)"
echo ""
echo "🔍 Key Metrics to Look For:"
echo "   - Requests per second (RPS)"
echo "   - Time per request"
echo "   - Connection times"
echo "   - Failed requests (should be 0)"
echo ""
echo "📈 Expected Performance with Virtual Threads & GraalVM:"
echo "   - RPS: 10,000+ per service"
echo "   - Response time: < 10ms (95th percentile)"
echo "   - Startup time: ~50ms"
echo "   - Memory usage: ~64MB per service"
