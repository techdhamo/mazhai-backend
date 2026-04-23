#!/bin/bash

# End-to-End Mazhai Platform Startup Script
set -e

echo "🚀 Starting Mazhai End-to-End Platform..."
echo ""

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

# Check prerequisites
check_prerequisites() {
    print_header "Checking Prerequisites..."
    
    # Check Docker
    if ! command -v docker &> /dev/null; then
        print_error "Docker not found. Please install Docker."
        exit 1
    fi
    
    # Check Docker Compose
    if ! command -v docker-compose &> /dev/null; then
        print_error "Docker Compose not found. Please install Docker Compose."
        exit 1
    fi
    
    # Check Java
    if ! command -v java &> /dev/null; then
        print_error "Java not found. Please install Java 21+."
        exit 1
    fi
    
    # Check Node.js
    if ! command -v node &> /dev/null; then
        print_error "Node.js not found. Please install Node.js 16+."
        exit 1
    fi
    
    print_status "All prerequisites satisfied! ✓"
    echo ""
}

# Start backend services
start_backend() {
    print_header "Starting Backend Services..."
    
    # Check if we're in the correct directory
    if [ ! -f "docker-compose.yml" ]; then
        print_error "docker-compose.yml not found. Please run from mazhai-backend directory."
        exit 1
    fi
    
    # Start services
    print_status "Starting Docker Compose services..."
    docker-compose up -d
    
    # Wait for services to be ready
    print_status "Waiting for services to be ready..."
    sleep 20
    
    # Check service health
    check_service_health() {
        local service_name=$1
        local url=$2
        local max_attempts=30
        local attempt=1
        
        while [ $attempt -le $max_attempts ]; do
            if curl -f -s "$url" > /dev/null 2>&1; then
                print_status "$service_name is healthy ✓"
                return 0
            fi
            
            print_warning "Attempt $attempt/$max_attempts: $service_name not ready yet..."
            sleep 2
            ((attempt++))
        done
        
        print_error "$service_name failed to become healthy"
        return 1
    }
    
    # Check all services
    check_service_health "API Gateway" "http://localhost:8080/actuator/health"
    check_service_health "User Service" "http://localhost:8081/actuator/health"
    check_service_health "Assignment Service" "http://localhost:8082/actuator/health"
    check_service_health "Wallet Service" "http://localhost:8083/actuator/health"
    check_service_health "Notification Service" "http://localhost:8084/actuator/health"
    
    print_status "All backend services are running! ✓"
    echo ""
}

# Create test data
create_test_data() {
    print_header "Creating Test Data..."
    
    # Create test user
    print_status "Creating test user..."
    USER_RESPONSE=$(curl -s -X POST http://localhost:8080/api/v1/users \
        -H "Content-Type: application/json" \
        -d '{
            "name": "Alex Chen",
            "email": "alex@learnhub.dev",
            "currentView": "LEARNER",
            "education": "B.S. Computer Science",
            "experience": "5+ years full-stack development",
            "bio": "Passionate about learning and teaching React Native",
            "location": "San Francisco, CA",
            "languages": "[\"English\", \"Spanish\"]"
        }')
    
    if echo "$USER_RESPONSE" | grep -q "id"; then
        print_status "Test user created successfully ✓"
        USER_ID=$(echo "$USER_RESPONSE" | grep -o '"id":"[^"]*' | cut -d'"' -f4)
        print_status "User ID: $USER_ID"
    else
        print_warning "Test user creation failed or user already exists"
    fi
    
    # Create test assignment
    print_status "Creating test assignment..."
    ASSIGNMENT_RESPONSE=$(curl -s -X POST http://localhost:8080/api/v1/assignments \
        -H "Content-Type: application/json" \
        -d '{
            "title": "React Native Navigation Help",
            "description": "Need help implementing complex navigation patterns in React Native with TypeScript",
            "deadline": "2024-12-31T23:59:59Z",
            "requiredSkills": "[\"React Native\", \"TypeScript\", \"Navigation\"]",
            "budget": 75,
            "postedBy": "test-user-id",
            "complexity": "MEDIUM"
        }')
    
    if echo "$ASSIGNMENT_RESPONSE" | grep -q "id"; then
        print_status "Test assignment created successfully ✓"
        ASSIGNMENT_ID=$(echo "$ASSIGNMENT_RESPONSE" | grep -o '"id":"[^"]*' | cut -d'"' -f4)
        print_status "Assignment ID: $ASSIGNMENT_ID"
    else
        print_warning "Test assignment creation failed or assignment already exists"
    fi
    
    echo ""
}

# Start mobile app
start_mobile() {
    print_header "Starting Mobile App..."
    
    # Check if mobile app directory exists
    if [ ! -d "../LearnHub" ]; then
        print_warning "Mobile app directory not found at ../LearnHub"
        print_status "Please ensure the mobile app is in the correct location"
        echo ""
        print_status "Backend services are running at:"
        print_status "  API Gateway: http://localhost:8080"
        print_status "  User Service: http://localhost:8081"
        print_status "  Assignment Service: http://localhost:8082"
        print_status "  Wallet Service: http://localhost:8083"
        print_status "  Notification Service: http://localhost:8084"
        print_status ""
        print_status "Prometheus: http://localhost:9090"
        print_status "Grafana: http://localhost:3000 (admin/admin)"
        return
    fi
    
    cd ../LearnHub
    
    # Check if node_modules exists
    if [ ! -d "node_modules" ]; then
        print_status "Installing mobile app dependencies..."
        npm install
    fi
    
    print_status "Starting mobile app development server..."
    print_status "Mobile app will be available at: http://localhost:8082"
    print_status ""
    print_status "Press Ctrl+C to stop the mobile app"
    print_status ""
    
    # Start mobile app
    npm start web
}

# Show final status
show_status() {
    print_header "🎉 Mazhai Platform is Ready!"
    echo ""
    print_status "Backend Services:"
    print_status "  🌐 API Gateway:     http://localhost:8080"
    print_status "  👤 User Service:    http://localhost:8081"
    print_status "  📋 Assignment:     http://localhost:8082"
    print_status "  💰 Wallet Service:  http://localhost:8083"
    print_status "  🔔 Notification:   http://localhost:8084"
    echo ""
    print_status "Monitoring:"
    print_status "  📊 Prometheus:      http://localhost:9090"
    print_status "  📈 Grafana:         http://localhost:3000 (admin/admin)"
    echo ""
    print_status "Mobile App:"
    print_status "  📱 Mobile App:      http://localhost:8082"
    echo ""
    print_status "Test the integration:"
    print_status "  1. Open mobile app at http://localhost:8082"
    print_status "  2. Switch between LEARNER and TUTOR roles"
    print_status "  3. Create and apply to assignments"
    print_status "  4. Check wallet transactions"
    print_status "  5. View real-time updates"
    echo ""
    print_status "API Examples:"
    print_status "  curl http://localhost:8080/api/v1/users"
    print_status "  curl http://localhost:8080/api/v1/assignments"
    print_status "  curl http://localhost:8080/actuator/health"
    echo ""
    print_status "To stop all services:"
    print_status "  cd mazhai-backend && docker-compose down"
    echo ""
}

# Main execution
main() {
    echo "=========================================="
    echo "🚀 Mazhai End-to-End Platform Startup"
    echo "=========================================="
    echo ""
    
    check_prerequisites
    start_backend
    create_test_data
    start_mobile
    show_status
}

# Handle script interruption
trap 'echo ""; print_status "Shutting down..."; exit 0' INT

# Run main function
main
