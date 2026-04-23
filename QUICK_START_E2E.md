# 🚀 Mazhai End-to-End Quick Start

## ⚡ Complete Mobile + Backend Integration

This guide gets your entire Mazhai ecosystem running in minutes.

---

## 🏗 System Requirements

### **Backend Requirements**
- Java 21+ with GraalVM
- Docker & Docker Compose
- Git

### **Mobile Requirements**
- Node.js 16+
- Expo CLI
- React Native development environment

---

## 🚀 5-Minute Complete Setup

### **1. Clone & Setup Repositories**
```bash
# Clone backend
git clone <backend-repo>
cd mazhai-backend

# Clone mobile app (in separate terminal)
git clone <mobile-repo>
cd LearnHub
```

### **2. Start Backend Services**
```bash
cd mazhai-backend

# Start all microservices
docker-compose up -d

# Wait for services to be ready
sleep 15

# Check services are running
curl http://localhost:8080/actuator/health
```

### **3. Start Mobile App**
```bash
cd LearnHub

# Install dependencies
npm install

# Start development server
npm start web
```

### **4. Test End-to-End Flow**

#### **Open Mobile App**
- Navigate to: http://localhost:8082
- You should see the Mazhai Mobile app

#### **Create First User**
```bash
# Create user via API
curl -X POST http://localhost:8080/api/v1/users \
  -H "Content-Type: application/json" \
  -d '{
    "name": "Alex Chen",
    "email": "alex@learnhub.dev",
    "currentView": "LEARNER",
    "education": "B.S. Computer Science",
    "experience": "5+ years development",
    "bio": "Passionate learner and tutor",
    "location": "San Francisco, CA",
    "languages": "[\"English\", \"Spanish\"]"
  }'
```

#### **Create Assignment**
```bash
# Create assignment via API
curl -X POST http://localhost:8080/api/v1/assignments \
  -H "Content-Type: application/json" \
  -d '{
    "title": "React Native Navigation Help",
    "description": "Need help with navigation and state management in React Native",
    "deadline": "2024-12-31T23:59:59Z",
    "requiredSkills": "[\"React Native\", \"TypeScript\", \"Navigation\"]",
    "budget": 75,
    "postedBy": "user-uuid-here",
    "complexity": "MEDIUM"
  }'
```

#### **Test in Mobile App**
1. Open the mobile app
2. Navigate to **Jobs** tab
3. See the assignment you created
4. Switch to **Tutor** role
5. Apply to the assignment
6. Check **Dashboard** for updates

---

## 📱 Mobile App Features

### **Connected to Backend**
- ✅ **User Management** via User Service
- ✅ **Assignment Creation** via Assignment Service  
- ✅ **Role Switching** via User Service
- ✅ **Wallet Operations** via Wallet Service
- ✅ **Real-time Updates** via Notification Service

### **API Integration Points**
```typescript
// User Service Integration
POST /api/v1/users              # Create user
PUT  /api/v1/users/{id}/role    # Switch role
GET  /api/v1/users/{id}         # Get user

// Assignment Service Integration  
GET  /api/v1/assignments        # List assignments
POST /api/v1/assignments        # Create assignment
POST /api/v1/assignments/{id}/apply # Apply to assignment

// Wallet Service Integration
GET  /api/v1/wallets/user/{id}  # Get wallet
POST /api/v1/wallets/user/{id}/add # Add coins
POST /api/v1/wallets/user/{id}/spend # Spend coins
```

---

## 🔍 Monitoring & Debugging

### **Backend Monitoring**
```bash
# Check all services
docker-compose ps

# View logs
docker-compose logs -f

# Health checks
curl http://localhost:8080/actuator/health
curl http://localhost:8081/actuator/health
curl http://localhost:8082/actuator/health
curl http://localhost:8083/actuator/health
curl http://localhost:8084/actuator/health
```

### **Mobile Debugging**
```bash
# View mobile app logs
npm start web

# Check browser console for API calls
# Network tab shows HTTP requests
# Console shows any errors
```

### **Performance Metrics**
```bash
# Backend metrics
curl http://localhost:8080/actuator/metrics

# Grafana dashboard
open http://localhost:3000
# Username: admin, Password: admin
```

---

## 🧪 End-to-End Test Scenarios

### **Scenario 1: Learner Journey**
1. **Create User** as LEARNER
2. **Create Assignment** with budget
3. **View Assignment** in mobile app
4. **See Wallet** balance decrease

### **Scenario 2: Tutor Journey**  
1. **Switch Role** to TUTOR
2. **Browse Assignments** in mobile app
3. **Apply to Assignment**
4. **Track Application** status

### **Scenario 3: Complete Workflow**
1. **Learner posts assignment**
2. **Tutor applies and gets assigned**
3. **Work is completed**
4. **Payment is processed**
5. **Ratings are exchanged**

---

## 🔧 Troubleshooting

### **Common Issues**

#### **Backend Not Starting**
```bash
# Check Docker
docker --version
docker-compose --version

# Reset services
docker-compose down -v
docker-compose up -d
```

#### **Mobile App Not Connecting**
```bash
# Check API Gateway
curl http://localhost:8080/actuator/health

# Check CORS settings
# Backend should allow mobile origins
```

#### **Database Issues**
```bash
# Reset database
docker-compose down -v postgres
docker-compose up -d postgres
```

#### **Port Conflicts**
```bash
# Check what's using ports
lsof -i :8080-8084

# Kill processes
kill -9 <PID>
```

---

## 📊 Performance Verification

### **Expected Performance**
- **Backend**: 10,000+ RPS per service
- **Mobile**: < 100ms API response times
- **Startup**: Backend ~50ms (native), Mobile ~2s
- **Memory**: Backend ~64MB per service

### **Load Testing**
```bash
# Run performance tests
cd mazhai-backend
./scripts/performance-test.sh
```

### **Mobile Performance**
```bash
# Test mobile responsiveness
# Use browser dev tools
# Monitor network requests
# Check console for errors
```

---

## 🚀 Production Deployment

### **Backend Production**
```bash
# Deploy to Kubernetes
cd mazhai-backend
kubectl apply -f k8s/

# Check deployment
kubectl get pods -n mazhai
```

### **Mobile Production**
```bash
# Build for production
cd LearnHub
expo build:android
expo build:ios

# Update API URL for production
# Change API_BASE_URL to production endpoint
```

---

## 🎯 Success Indicators

### **✅ Backend Running**
- All 5 services healthy
- API Gateway responding
- Database connected
- Metrics available

### **✅ Mobile App Working**
- App loads without errors
- API calls successful
- Data displays correctly
- Real-time updates working

### **✅ End-to-End Flow**
- User can switch roles
- Assignments can be created/applied
- Wallet transactions work
- Notifications are received

---

## 📚 Next Steps

1. **Explore Features**: Try all mobile app features
2. **Test Performance**: Run load tests
3. **Add Features**: Implement new functionality
4. **Deploy**: Push to production
5. **Monitor**: Set up alerts and dashboards

---

## 🎉 Congratulations!

You now have a complete end-to-end Mazhai ecosystem:

- **🏗 Microservices Backend** with Virtual Threads & GraalVM
- **📱 React Native Mobile App** with full backend integration  
- **🔄 Real-time Communication** between mobile and backend
- **📊 Monitoring & Observability** for the entire system
- **🚀 Production Ready** architecture and deployment

The complete tutor-learner assignment platform is now running! 🚀
