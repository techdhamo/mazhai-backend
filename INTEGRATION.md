# 🔗 Mazhai End-to-End Integration Guide

## 📱 Mobile App ↔ Backend Integration

This guide shows how to integrate the React Native Mazhai Mobile app with the Java microservices backend.

---

## 🏗 Architecture Overview

```
┌─────────────────┐    HTTP/HTTPS    ┌─────────────────┐
│   React Native   │ ◄──────────────► │   API Gateway   │
│   Mobile App     │                  │   (Port 8080)    │
│                 │                  │                 │
│ - User Context   │                  │ - Load Balancing │
│ - Wallet Hook    │                  │ - Auth/Security │
│ - Assignment WF  │                  │ - Rate Limiting │
└─────────────────┘                  └─────────────────┘
                                              │
                    ┌─────────────────────┼─────────────────────┐
                    │                     │                     │
            ┌───────▼──────┐    ┌────────▼────────┐    ┌───────▼──────┐
            │ User Service │    │ Assignment      │    │ Wallet       │
            │ (Port 8081)   │    │ Service         │    │ Service      │
            │              │    │ (Port 8082)      │    │ (Port 8083)   │
            │ - Auth        │    │ - Job Mgmt      │    │ - Transactions│
            │ - Profiles    │    │ - Applications  │    │ - Coin Econ  │
            └──────────────┘    └─────────────────┘    └──────────────┘
```

---

## 🚀 Quick Integration Setup

### **1. Start Backend Services**
```bash
cd mazhai-backend
docker-compose up -d
```

### **2. Configure Mobile App**
```typescript
// app/config/api.ts
export const API_CONFIG = {
  BASE_URL: __DEV__ ? 'http://localhost:8080' : 'https://api.mazhai.dev',
  TIMEOUT: 10000,
  RETRY_ATTEMPTS: 3,
} as const;
```

### **3. Update Mobile API Calls**
```typescript
// app/services/api.ts
import { API_CONFIG } from '../config/api';

class ApiService {
  private baseURL = API_CONFIG.BASE_URL;

  async request<T>(endpoint: string, options: RequestInit = {}): Promise<T> {
    const url = `${this.baseURL}${endpoint}`;
    
    const response = await fetch(url, {
      headers: {
        'Content-Type': 'application/json',
        'Authorization': `Bearer ${await this.getAuthToken()}`,
        ...options.headers,
      },
      ...options,
    });

    if (!response.ok) {
      throw new Error(`API Error: ${response.status}`);
    }

    return response.json();
  }

  private async getAuthToken(): Promise<string> {
    // Get JWT from secure storage
    return await SecureStore.getItemAsync('jwt_token') || '';
  }
}
```

---

## 📱 Mobile App Integration Points

### **User Service Integration**

#### **Update UserContext.tsx**
```typescript
// app/context/UserContext.tsx
import { ApiService } from '../services/api';

export const UserProvider: React.FC<{ children: ReactNode }> = ({ children }) => {
  const [state, dispatch] = useReducer(userReducer, initialState);
  const apiService = new ApiService();

  const switchRole = async (newRole: AccountType) => {
    try {
      dispatch({ type: 'SET_LOADING', payload: true });
      
      const response = await apiService.request(`/api/v1/users/${state.user?.id}/role`, {
        method: 'PUT',
        body: JSON.stringify({ newCurrentView: newRole }),
      });

      dispatch({ type: 'SET_USER', payload: response });
      
      // Update local storage
      await SecureStore.setItemAsync('user_data', JSON.stringify(response));
    } catch (error) {
      dispatch({ type: 'SET_ERROR', payload: 'Failed to switch role' });
    }
  };

  const createUser = async (userData: CreateUserData) => {
    try {
      dispatch({ type: 'SET_LOADING', payload: true });
      
      const user = await apiService.request('/api/v1/users', {
        method: 'POST',
        body: JSON.stringify(userData),
      });

      dispatch({ type: 'SET_USER', payload: user });
      return user;
    } catch (error) {
      dispatch({ type: 'SET_ERROR', payload: 'Failed to create user' });
      throw error;
    }
  };

  return (
    <UserContext.Provider value={{ state, switchRole, createUser, ... }}>
      {children}
    </UserContext.Provider>
  );
};
```

### **Assignment Service Integration**

#### **Update useAssignmentWorkflow.ts**
```typescript
// app/hooks/useAssignmentWorkflow.ts
import { ApiService } from '../services/api';

export const useAssignmentWorkflow = () => {
  const apiService = new ApiService();

  const createJob = async (jobData: CreateJobData): Promise<AssignmentJob> => {
    try {
      const job = await apiService.request('/api/v1/assignments', {
        method: 'POST',
        body: JSON.stringify(jobData),
      });
      
      return job;
    } catch (error) {
      throw new Error('Failed to create assignment');
    }
  };

  const applyToJob = async (jobId: string, tutorId: string): Promise<AssignmentJob> => {
    try {
      const job = await apiService.request(`/api/v1/assignments/${jobId}/apply?tutorId=${tutorId}`, {
        method: 'POST',
      });
      
      return job;
    } catch (error) {
      throw new Error('Failed to apply to assignment');
    }
  };

  const getJobs = async (status: string = 'POSTED'): Promise<AssignmentJob[]> => {
    try {
      const jobs = await apiService.request(`/api/v1/assignments?status=${status}`);
      return jobs;
    } catch (error) {
      throw new Error('Failed to fetch assignments');
    }
  };

  return {
    createJob,
    applyToJob,
    getJobs,
    // ... other methods
  };
};
```

### **Wallet Service Integration**

#### **Update useWallet.ts**
```typescript
// app/hooks/useWallet.ts
import { ApiService } from '../services/api';

export const useWallet = () => {
  const apiService = new ApiService();

  const getWallet = async (userId: string): Promise<Wallet> => {
    try {
      const wallet = await apiService.request(`/api/v1/wallets/user/${userId}`);
      return wallet;
    } catch (error) {
      throw new Error('Failed to fetch wallet');
    }
  };

  const addCoins = async (userId: string, amount: number, description: string): Promise<Transaction> => {
    try {
      const transaction = await apiService.request(`/api/v1/wallets/user/${userId}/add`, {
        method: 'POST',
        body: JSON.stringify({ amount, description }),
      });
      
      return transaction;
    } catch (error) {
      throw new Error('Failed to add coins');
    }
  };

  const spendCoins = async (userId: string, amount: number, description: string): Promise<Transaction> => {
    try {
      const transaction = await apiService.request(`/api/v1/wallets/user/${userId}/spend`, {
        method: 'POST',
        body: JSON.stringify({ amount, description }),
      });
      
      return transaction;
    } catch (error) {
      throw new Error('Failed to spend coins');
    }
  };

  return {
    getWallet,
    addCoins,
    spendCoins,
    // ... other methods
  };
};
```

---

## 🔐 Authentication Integration

### **JWT Token Management**
```typescript
// app/services/auth.ts
import * as SecureStore from 'expo-secure-store';
import { ApiService } from './api';

export class AuthService {
  private apiService = new ApiService();

  async login(email: string, password: string): Promise<User> {
    try {
      const response = await this.apiService.request('/api/v1/auth/login', {
        method: 'POST',
        body: JSON.stringify({ email, password }),
      });

      // Store JWT token
      await SecureStore.setItemAsync('jwt_token', response.token);
      await SecureStore.setItemAsync('user_data', JSON.stringify(response.user));

      return response.user;
    } catch (error) {
      throw new Error('Login failed');
    }
  }

  async logout(): Promise<void> {
    try {
      await this.apiService.request('/api/v1/auth/logout', {
        method: 'POST',
      });
    } finally {
      // Clear local storage
      await SecureStore.deleteItemAsync('jwt_token');
      await SecureStore.deleteItemAsync('user_data');
    }
  }

  async isAuthenticated(): Promise<boolean> {
    const token = await SecureStore.getItemAsync('jwt_token');
    return !!token;
  }

  async getCurrentUser(): Promise<User | null> {
    try {
      const userData = await SecureStore.getItemAsync('user_data');
      return userData ? JSON.parse(userData) : null;
    } catch {
      return null;
    }
  }
}
```

---

## 🔄 Real-time Updates

### **WebSocket Integration**
```typescript
// app/services/websocket.ts
import { io, Socket } from 'socket.io-client';

export class WebSocketService {
  private socket: Socket | null = null;
  private baseURL = 'http://localhost:8084'; // Notification service

  connect(userId: string): void {
    this.socket = io(this.baseURL, {
      auth: { userId },
    });

    this.socket.on('connect', () => {
      console.log('Connected to notification service');
    });

    this.socket.on('notification', (notification) => {
      // Handle real-time notifications
      this.handleNotification(notification);
    });

    this.socket.on('assignment_update', (update) => {
      // Handle assignment status updates
      this.handleAssignmentUpdate(update);
    });
  }

  disconnect(): void {
    if (this.socket) {
      this.socket.disconnect();
      this.socket = null;
    }
  }

  private handleNotification(notification: Notification): void {
    // Emit notification to global state
    // Use React Context or Event Bus
  }

  private handleAssignmentUpdate(update: AssignmentUpdate): void {
    // Update assignment state in real-time
    // Refresh relevant UI components
  }
}
```

---

## 📱 Mobile App Updates

### **Update package.json**
```json
{
  "dependencies": {
    "expo-secure-store": "~12.8.1",
    "socket.io-client": "^4.7.4",
    "react-native-dotenv": "^3.4.11"
  }
}
```

### **Environment Configuration**
```bash
# .env
API_BASE_URL=http://localhost:8080
WEBSOCKET_URL=http://localhost:8084
JWT_SECRET=your-jwt-secret
```

---

## 🧪 End-to-End Testing

### **Integration Test Script**
```typescript
// __tests__/integration.test.ts
import { renderHook, act } from '@testing-library/react-native';
import { UserProvider } from '../app/context/UserContext';
import { useUser } from '../app/hooks/useUser';

describe('User Integration', () => {
  it('should create user and switch role', async () => {
    const wrapper = ({ children }) => <UserProvider>{children}</UserProvider>;
    
    const { result } = renderHook(() => useUser(), { wrapper });
    
    // Create user
    await act(async () => {
      await result.current.createUser({
        name: 'Test User',
        email: 'test@example.com',
        currentView: 'LEARNER',
        // ... other fields
      });
    });

    expect(result.current.state.user?.currentView).toBe('LEARNER');

    // Switch role
    await act(async () => {
      await result.current.switchRole('TUTOR');
    });

    expect(result.current.state.user?.currentView).toBe('TUTOR');
  });
});
```

---

## 🚀 Deployment Integration

### **Production Configuration**
```typescript
// app/config/api.prod.ts
export const API_CONFIG = {
  BASE_URL: 'https://api.mazhai.dev',
  TIMEOUT: 15000,
  RETRY_ATTEMPTS: 3,
} as const;
```

### **Build Configuration**
```javascript
// metro.config.js
module.exports = {
  resolver: {
    alias: {
      '@config': './app/config',
      '@services': './app/services',
      '@hooks': './app/hooks',
    },
  },
};
```

---

## 📊 Performance Monitoring

### **Mobile Performance Tracking**
```typescript
// app/services/performance.ts
export class PerformanceService {
  static trackApiCall(endpoint: string, duration: number): void {
    // Send performance metrics to backend
    fetch(`${API_CONFIG.BASE_URL}/api/v1/metrics/mobile`, {
      method: 'POST',
      headers: { 'Content-Type': 'application/json' },
      body: JSON.stringify({
        endpoint,
        duration,
        platform: Platform.OS,
        timestamp: Date.now(),
      }),
    });
  }

  static trackError(error: Error, context: string): void {
    // Send error reports
    fetch(`${API_CONFIG.BASE_URL}/api/v1/errors/mobile`, {
      method: 'POST',
      headers: { 'Content-Type': 'application/json' },
      body: JSON.stringify({
        message: error.message,
        stack: error.stack,
        context,
        platform: Platform.OS,
        timestamp: Date.now(),
      }),
    });
  }
}
```

---

## 🔧 Troubleshooting

### **Common Issues**

#### **CORS Issues**
```yaml
# Backend: application.yml
spring:
  web:
    cors:
      allowed-origins: "http://localhost:8081,exp://*" # Expo dev
      allowed-methods: "GET,POST,PUT,DELETE,OPTIONS"
      allowed-headers: "*"
      allow-credentials: true
```

#### **Network Issues**
```typescript
// app/services/api.ts
const request = async (endpoint: string, options = {}) => {
  try {
    const response = await fetch(url, options);
    return response.json();
  } catch (error) {
    if (error instanceof TypeError && error.message.includes('Network request failed')) {
      // Handle network issues
      throw new Error('Network unavailable. Please check your connection.');
    }
    throw error;
  }
};
```

---

## 🎯 Integration Checklist

- [ ] Backend services running (`docker-compose up -d`)
- [ ] Mobile app API configuration updated
- [ ] JWT authentication implemented
- [ ] User service integration complete
- [ ] Assignment service integration complete
- [ ] Wallet service integration complete
- [ ] Real-time notifications working
- [ ] Error handling implemented
- [ ] Performance monitoring setup
- [ ] End-to-end tests passing

---

## 🚀 Next Steps

1. **Start the backend**: `cd mazhai-backend && docker-compose up -d`
2. **Update mobile app**: Apply the integration changes
3. **Test the flow**: Create user → Switch role → Create assignment → Apply
4. **Monitor performance**: Check Grafana dashboards
5. **Deploy to production**: Use Kubernetes manifests

The complete end-to-end Mazhai ecosystem is now ready! 🎉
