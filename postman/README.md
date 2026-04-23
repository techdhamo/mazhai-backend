# 📮 Postman API Collection for Mazhai Backend

## 🚀 Complete API Testing Suite

This Postman collection provides comprehensive testing for all Mazhai Backend microservices with Java 21 Virtual Threads and GraalVM.

---

## 📥 Import Instructions

### **1. Import Collection**
1. Open Postman
2. Click **Import** in the top left
3. Select **File** → **Upload Files**
4. Choose `Mazhai_Backend_API.postman_collection.json`
5. Click **Import**

### **2. Set Environment Variables**
The collection uses automatic variables, but you can set these manually if needed:
- `user_id`: ID of created user (auto-populated)
- `assignment_id`: ID of created assignment (auto-populated)
- `timestamp`: Unique timestamp (auto-generated)
- `randomInteger`: Random number for load testing (auto-generated)

---

## 🏗 Collection Structure

### **🏥 Health Checks**
- API Gateway Health
- User Service Health  
- Assignment Service Health
- Wallet Service Health
- Notification Service Health

### **👤 User Service**
- Create User
- Get User by ID
- Get User by Email
- Switch Role (Learner ↔ Tutor)
- Get All Users
- Check Email Exists
- Delete User

### **📋 Assignment Service**
- Create Assignment
- Get Assignment by ID
- Get All Assignments (with pagination)
- Get Assignments by User
- Update Assignment Status
- Apply to Assignment
- Assign to Tutor
- Delete Assignment

### **💰 Wallet Service**
- Get User Wallet
- Add Coins to Wallet
- Spend Coins from Wallet
- Get Wallet Transactions
- Get Wallet Balance

### **🔔 Notification Service**
- Get User Notifications
- Mark Notification as Read
- Send Test Notification

### **📊 Metrics & Monitoring**
- Get Service Metrics
- Get Prometheus Metrics

### **🧪 Test Scenarios**
- **Complete User Journey**: Full workflow from user creation to payment
- **Load Testing**: Concurrent user and assignment creation

---

## 🚀 Quick Start

### **1. Start Backend Services**
```bash
cd mazhai-backend
docker-compose up -d
```

### **2. Run Health Checks**
1. Open the **🏥 Health Checks** folder
2. Run all health check requests
3. Verify all services return `UP` status

### **3. Test Complete User Journey**
1. Open the **🧪 Test Scenarios** → **Complete User Journey** folder
2. Run requests in sequence (1-9)
3. Watch the complete workflow execute

### **4. Explore Individual APIs**
- Test specific endpoints you're interested in
- Use the pre-filled sample data
- Modify requests to test different scenarios

---

## 🎯 Key Features

### **✅ Automatic Variable Management**
- User IDs stored automatically after creation
- Assignment IDs tracked for subsequent requests
- Timestamps and random numbers generated for unique data

### **✅ Performance Testing**
- Response time assertions (< 500ms)
- Performance warnings for slow responses
- Load testing scenarios included

### **✅ Complete Workflows**
- End-to-end user journey testing
- Realistic test data and scenarios
- Business logic validation

### **✅ Error Handling**
- Proper HTTP status code testing
- JSON response validation
- Error message verification

---

## 📊 Expected Performance

### **Response Times**
- **Health Checks**: < 10ms
- **User Operations**: < 100ms
- **Assignment Operations**: < 150ms
- **Wallet Operations**: < 50ms
- **Notifications**: < 100ms

### **Status Codes**
- **200**: Success
- **201**: Created
- **400**: Bad Request
- **404**: Not Found
- **500**: Server Error

---

## 🧪 Test Scenarios Explained

### **Complete User Journey**
This scenario tests the full business workflow:

1. **Create Learner User** → New learner account
2. **Add Welcome Bonus** → Initial coins in wallet
3. **Create Assignment** → Learner posts high-complexity job
4. **Create Tutor User** → Expert tutor account
5. **Apply to Assignment** → Tutor applies for job
6. **Assign to Tutor** → Learner accepts tutor
7. **Complete Assignment** → Mark work as done
8. **Pay Tutor** → Process payment (deduct from learner)
9. **Add Earnings** → Credit tutor (minus platform fee)

### **Load Testing**
Tests system performance under concurrent load:
- Multiple user creation requests
- Multiple assignment creation requests
- Random data generation for uniqueness

---

## 🔧 Customization

### **Modify Test Data**
Edit the request bodies to test different scenarios:

```json
{
  "name": "Custom Test User",
  "email": "custom.{{timestamp}}@test.com",
  "currentView": "TUTOR",
  "education": "Custom education",
  "experience": "Custom experience",
  "bio": "Custom bio",
  "location": "Custom location",
  "languages": "[\"English\", \"Spanish\"]"
}
```

### **Add New Tests**
1. Duplicate an existing request
2. Modify the endpoint and data
3. Add to appropriate folder
4. Update test scripts if needed

### **Environment Variables**
Add custom variables for your testing:
```javascript
// In pre-request script
pm.collectionVariables.set('custom_var', 'custom_value');
```

---

## 📈 Performance Monitoring

### **Response Time Tracking**
The collection automatically logs response times:
- ✅ < 100ms: Fast
- ⚠️ 100-300ms: Moderate
- 🐌 > 300ms: Slow

### **Metrics Collection**
Run the **📊 Metrics & Monitoring** requests to:
- Check system performance
- Monitor virtual thread usage
- View request rates and error rates

---

## 🔍 Debugging Tips

### **Common Issues**

#### **Connection Refused**
```bash
# Check if services are running
curl http://localhost:8080/actuator/health
```

#### **Invalid JSON**
- Check request body syntax
- Verify all required fields are present
- Ensure proper escaping of quotes

#### **Variable Not Found**
- Run requests in correct order
- Check if previous request succeeded
- Verify variable names match

### **Debug Scripts**
Add console.log statements to test scripts:
```javascript
console.log('Current variables:', pm.collectionVariables.toObject());
```

---

## 🚀 Advanced Usage

### **Batch Testing**
Use Postman's Collection Runner:
1. Click **Runner** in the bottom left
2. Select the **Mazhai Backend API** collection
3. Choose iterations for load testing
4. Run with delays between requests

### **Environment Switching**
Create multiple environments:
- **Development**: localhost:8080
- **Staging**: staging-api.mazhai.dev
- **Production**: api.mazhai.dev

### **Automated Testing**
Export collection for CI/CD:
```bash
# Install Newman CLI
npm install -g newman

# Run collection
newman run "Mazhai Backend API.postman_collection.json" --environment production.postman_environment.json
```

---

## 📞 Support

### **Troubleshooting**
- Check backend logs: `docker-compose logs -f`
- Verify service health: `curl http://localhost:8080/actuator/health`
- Review Postman console for errors

### **Documentation**
- [Backend API Documentation](../docs/api.md)
- [Integration Guide](../INTEGRATION.md)
- [Performance Tuning](../docs/performance.md)

---

## 🎉 Success Indicators

### **✅ All Tests Pass**
- Health checks return UP status
- User creation and role switching work
- Assignment lifecycle completes successfully
- Wallet transactions process correctly
- Response times are within expected ranges

### **✅ Performance Metrics**
- Average response time < 200ms
- 95th percentile < 500ms
- Zero server errors (500)
- Consistent performance under load

---

**🚀 Ready to test the complete Mazhai Backend API!**

Import the collection, start the services, and explore the full power of Java 21 Virtual Threads and GraalVM microservices! 🎉
