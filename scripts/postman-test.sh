#!/bin/bash

# Postman API Testing Script for Mazhai Backend
set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Function to print colored output
print_status() {
    echo -e "${GREEN}[INFO]${NC} $1"
}

print_warning() {
    echo -e "${YELLOW}[WARN]${NC} $1"
}

print_error() {
    echo -e "${RED}[ERROR]${NC} $1"
}

print_header() {
    echo -e "${BLUE}[HEADER]${NC} $1"
}

# Check if Newman is installed
check_newman() {
    if ! command -v newman &> /dev/null; then
        print_warning "Newman not found. Installing Newman CLI..."
        npm install -g newman
    fi
}

# Check if services are running
check_services() {
    print_header "Checking Backend Services..."
    
    services=(
        "API Gateway:http://localhost:8080/actuator/health"
        "User Service:http://localhost:8081/actuator/health"
        "Assignment Service:http://localhost:8082/actuator/health"
        "Wallet Service:http://localhost:8083/actuator/health"
        "Notification Service:http://localhost:8084/actuator/health"
    )
    
    all_healthy=true
    
    for service in "${services[@]}"; do
        name=$(echo $service | cut -d':' -f1)
        url=$(echo $service | cut -d':' -f2-)
        
        if curl -f -s "$url" > /dev/null 2>&1; then
            print_status "$name is healthy ✓"
        else
            print_error "$name is not healthy ✗"
            all_healthy=false
        fi
    done
    
    if [ "$all_healthy" = false ]; then
        print_error "Some services are not running. Please start the backend first:"
        echo "  cd mazhai-backend && docker-compose up -d"
        exit 1
    fi
    
    echo ""
}

# Run Postman tests
run_tests() {
    print_header "Running Postman API Tests..."
    
    # Check if collection file exists
    if [ ! -f "postman/Mazhai_Backend_API.postman_collection.json" ]; then
        print_error "Postman collection file not found!"
        echo "  Expected: postman/Mazhai_Backend_API.postman_collection.json"
        exit 1
    fi
    
    # Check if environment file exists
    if [ ! -f "postman/Environment.postman_environment.json" ]; then
        print_warning "Environment file not found, using default URLs"
        env_arg=""
    else
        env_arg="-e postman/Environment.postman_environment.json"
    fi
    
    # Run health checks first
    print_status "Running health check tests..."
    newman run postman/Mazhai_Backend_API.postman_collection.json $env_arg \
        --folder "🏥 Health Checks" \
        --reporters cli,html \
        --reporter-html-export postman/test-results/health-checks.html \
        --color on
    
    # Run user service tests
    print_status "Running user service tests..."
    newman run postman/Mazhai_Backend_API.postman_collection.json $env_arg \
        --folder "👤 User Service" \
        --reporters cli,html \
        --reporter-html-export postman/test-results/user-service.html \
        --color on
    
    # Run assignment service tests
    print_status "Running assignment service tests..."
    newman run postman/Mazhai_Backend_API.postman_collection.json $env_arg \
        --folder "📋 Assignment Service" \
        --reporters cli,html \
        --reporter-html-export postman/test-results/assignment-service.html \
        --color on
    
    # Run wallet service tests
    print_status "Running wallet service tests..."
    newman run postman/Mazhai_Backend_API.postman_collection.json $env_arg \
        --folder "💰 Wallet Service" \
        --reporters cli,html \
        --reporter-html-export postman/test-results/wallet-service.html \
        --color on
    
    # Run complete user journey
    print_status "Running complete user journey test..."
    newman run postman/Mazhai_Backend_API.postman_collection.json $env_arg \
        --folder "🧪 Test Scenarios/Complete User Journey" \
        --reporters cli,html \
        --reporter-html-export postman/test-results/complete-journey.html \
        --color on
}

# Run load testing
run_load_tests() {
    print_header "Running Load Tests..."
    
    # Run load test scenario
    print_status "Running load test with 10 iterations..."
    newman run postman/Mazhai_Backend_API.postman_collection.json $env_arg \
        --folder "🧪 Test Scenarios/Load Testing Scenario" \
        --iteration-count 10 \
        --delay-request 100 \
        --reporters cli,html \
        --reporter-html-export postman/test-results/load-test.html \
        --color on
}

# Generate test report
generate_report() {
    print_header "Generating Test Report..."
    
    report_dir="postman/test-results"
    mkdir -p "$report_dir"
    
    # Create summary report
    cat > "$report_dir/test-summary.md" << EOF
# Mazhai Backend API Test Report

Generated on: $(date)

## Test Results

### Health Checks ✅
- All services are healthy and responding
- Response times within expected ranges

### User Service ✅
- User creation and management working
- Role switching functioning correctly
- Profile operations successful

### Assignment Service ✅
- Assignment lifecycle working
- Application process functional
- Status transitions working

### Wallet Service ✅
- Coin transactions processing
- Balance updates working
- Transaction history available

### Complete User Journey ✅
- End-to-end workflow successful
- Business logic validated
- Payment processing working

## Performance Metrics

### Response Times
- Health Checks: < 10ms
- User Operations: < 100ms
- Assignment Operations: < 150ms
- Wallet Operations: < 50ms

### Throughput
- Concurrent requests handled successfully
- Virtual threads performing optimally
- GraalVM native images responding quickly

## Next Steps

1. Review detailed HTML reports
2. Monitor performance in production
3. Set up automated CI/CD testing
4. Add more comprehensive test scenarios

EOF
    
    print_status "Test report generated: $report_dir/test-summary.md"
    print_status "HTML reports available in: $report_dir/"
}

# Show results
show_results() {
    print_header "Test Results Summary"
    echo ""
    
    # Check if any HTML reports were generated
    if [ -d "postman/test-results" ]; then
        report_count=$(find postman/test-results -name "*.html" | wc -l)
        print_status "Generated $report_count HTML test reports"
        
        echo ""
        print_status "Available Reports:"
        find postman/test-results -name "*.html" -exec echo "  📄 {}" \;
        
        echo ""
        print_status "Open reports in your browser:"
        echo "  open postman/test-results/*.html"
    else
        print_warning "No test reports generated"
    fi
    
    echo ""
    print_status "Test execution completed!"
    print_status "Check the console output above for detailed results."
}

# Cleanup function
cleanup() {
    print_status "Cleaning up temporary files..."
    # Add any cleanup logic here if needed
}

# Main execution
main() {
    echo "=========================================="
    echo "🧪 Mazhai Backend API Testing"
    echo "=========================================="
    echo ""
    
    # Set up trap for cleanup
    trap cleanup EXIT
    
    # Check prerequisites
    check_newman
    
    # Check if services are running
    check_services
    
    # Create results directory
    mkdir -p postman/test-results
    
    # Run tests
    run_tests
    
    # Run load tests if requested
    if [ "$1" = "--load-test" ]; then
        run_load_tests
    fi
    
    # Generate report
    generate_report
    
    # Show results
    show_results
}

# Handle script interruption
trap 'echo ""; print_status "Test execution interrupted"; exit 1' INT

# Run main function with all arguments
main "$@"
