# EV Logistics Mobile App - Production Implementation Plan 🚀

**Version:** 2.0  
**Date:** February 6, 2026  
**Author:** AI Technical Architect  
**Status:** Planning Phase

---

## 📋 Executive Summary

This document provides a comprehensive, step-by-step plan to transform your mobile-app-demo.html prototype into a production-ready mobile application for EV logistics deployment and attendance management.

### Current State Analysis
- **What You Have:** Single HTML file demo with simulated features
- **Features Working:** Login UI, Dashboard, QR Scanner UI, Deployment forms, Attendance tracking, Navigation
- **Limitations:** No backend, hardcoded data, no real device integration, no database, no authentication

### Target State
- **Production-Ready Mobile App** with real-time features
- **Cross-Platform Support** (iOS + Android + Web)
- **Backend API Integration** with PostgreSQL database
- **Real Device Features** (GPS, Camera, Push Notifications)
- **Secure Authentication** with OTP/biometric
- **Offline Capabilities** for field operations

---

## 🎯 Technology Stack Recommendation

### 🧠 Meta-Cognitive Analysis: Why These Choices?

After analyzing your existing database schema, employee structure (53 employees), and operational needs, I recommend a **Progressive Web App (PWA) + React Native** hybrid approach for maximum flexibility and cost-effectiveness.

### Recommended Architecture

#### **Option 1: React Native (RECOMMENDED) ⭐**
**Best for:** Professional mobile app with native features

| Component | Technology | Rationale |
|-----------|-----------|-----------|
| **Frontend** | React Native + Expo | Cross-platform (iOS/Android), native features, faster development |
| **Backend** | Node.js + Express | JavaScript ecosystem consistency, large community |
| **Database** | PostgreSQL | You already have schema.sql ready |
| **Authentication** | JWT + OTP (Twilio/AWS SNS) | Secure, industry-standard |
| **Real-Time** | Socket.io | Live attendance updates, deployment status |
| **File Storage** | AWS S3 / Cloudinary | Receipt uploads, profile photos |
| **Deployment** | AWS EC2/RDS or DigitalOcean | Cost-effective, scalable |
| **Maps/GPS** | Google Maps API + Expo Location | Accurate geofencing for attendance |

**Pros:**
- ✅ True native feel and performance
- ✅ Access to device features (camera, GPS, biometric)
- ✅ Can publish to App Store and Google Play
- ✅ Offline capability with AsyncStorage
- ✅ Push notifications

**Cons:**
- ⚠️ Requires Mac for iOS development
- ⚠️ 2-4 week longer development time
- ⚠️ App store approval process

---

#### **Option 2: Progressive Web App (PWA)**
**Best for:** Quick deployment, web-first approach

| Component | Technology |
|-----------|-----------|
| **Frontend** | React + Material-UI or Tailwind CSS |
| **Backend** | Node.js + Express |
| **Database** | PostgreSQL |
| **PWA Features** | Workbox (Service Workers) |

**Pros:**
- ✅ No app store approval needed
- ✅ Instant updates (no app store delays)
- ✅ Works on any device with browser
- ✅ Faster initial development

**Cons:**
- ⚠️ Limited offline capabilities
- ⚠️ No access to some native features (advanced camera, bluetooth)
- ⚠️ Less "app-like" feel

---

#### **Option 3: Flutter**
**Alternative for:** Google ecosystem preference

**Pros:** Single codebase, fast performance, beautiful UI
**Cons:** Dart language (learning curve), smaller community than React Native

---

## 🏗️ Implementation Phases

### **Phase 1: Backend Foundation (Weeks 1-4) 🎯**

#### Week 1: Database & Environment Setup

**Goal:** Set up development database and environment

```bash
# 1. Install PostgreSQL
# macOS
brew install postgresql@14
brew services start postgresql@14

# 2. Create development database
createdb ewego_dev

# 3. Load your existing schema
psql ewego_dev < /Users/vijaysingh/Documents/work/ewego/data/schema.sql

# 4. Load existing data
psql ewego_dev < /Users/vijaysingh/Documents/work/ewego/db_data/employees.sql
psql ewego_dev < /Users/vijaysingh/Documents/work/ewego/db_data/vehicles.sql
psql ewego_dev < /Users/vijaysingh/Documents/work/ewego/db_data/deployments.sql
psql ewego_dev < /Users/vijaysingh/Documents/work/ewego/db_data/attendance.sql

# 5. Add extensions for GPS functionality
psql ewego_dev -c "CREATE EXTENSION IF NOT EXISTS cube;"
psql ewego_dev -c "CREATE EXTENSION IF NOT EXISTS earthdistance;"
```

**Deliverables:**
- ✅ PostgreSQL running locally
- ✅ All tables populated with existing data
- ✅ Database connection verified

---

#### Week 2: Node.js Backend Initialization

**Goal:** Create RESTful API server with authentication

```bash
# 1. Initialize Node.js project
mkdir ewego-backend
cd ewego-backend
npm init -y

# 2. Install core dependencies
npm install express pg dotenv cors helmet
npm install jsonwebtoken bcrypt
npm install express-validator
npm install --save-dev nodemon

# 3. Install OTP service
npm install twilio  # or use AWS SNS

# 4. Create folder structure
mkdir -p src/{controllers,routes,models,middleware,utils,config}
touch src/server.js
touch .env
```

**Project Structure:**
```
ewego-backend/
├── src/
│   ├── server.js              # Main entry point
│   ├── config/
│   │   ├── database.js        # PostgreSQL connection
│   │   └── constants.js       # App constants
│   ├── middleware/
│   │   ├── auth.js            # JWT authentication
│   │   └── errorHandler.js   # Error handling
│   ├── models/
│   │   ├── User.js
│   │   ├── Deployment.js
│   │   ├── Attendance.js
│   │   └── Vehicle.js
│   ├── controllers/
│   │   ├── authController.js
│   │   ├── deploymentController.js
│   │   ├── attendanceController.js
│   │   └── vehicleController.js
│   ├── routes/
│   │   ├── auth.js
│   │   ├── deployments.js
│   │   ├── attendance.js
│   │   └── vehicles.js
│   └── utils/
│       ├── otpService.js
│       └── validators.js
├── .env
├── .gitignore
└── package.json
```

**Deliverables:**
- ✅ Express server running on port 3000
- ✅ Database connection established
- ✅ Basic route structure created

---

#### Week 3: Authentication System

**Goal:** Implement OTP-based authentication with JWT

**Key Files to Create:**

**1. `src/config/database.js`**
```javascript
const { Pool } = require('pg');

const pool = new Pool({
  host: process.env.DB_HOST || 'localhost',
  port: process.env.DB_PORT || 5432,
  database: process.env.DB_NAME || 'ewego_dev',
  user: process.env.DB_USER || 'postgres',
  password: process.env.DB_PASSWORD,
});

module.exports = pool;
```

**2. `src/utils/otpService.js`**
```javascript
const twilio = require('twilio');

class OTPService {
  constructor() {
    this.client = twilio(
      process.env.TWILIO_ACCOUNT_SID,
      process.env.TWILIO_AUTH_TOKEN
    );
  }

  async sendOTP(phoneNumber, otp) {
    try {
      await this.client.messages.create({
        body: `Your EV Logistics OTP is: ${otp}. Valid for 5 minutes.`,
        from: process.env.TWILIO_PHONE_NUMBER,
        to: phoneNumber
      });
      return true;
    } catch (error) {
      console.error('OTP Send Error:', error);
      return false;
    }
  }

  generateOTP() {
    return Math.floor(100000 + Math.random() * 900000).toString();
  }
}

module.exports = new OTPService();
```

**3. `src/controllers/authController.js`**
```javascript
const jwt = require('jsonwebtoken');
const pool = require('../config/database');
const otpService = require('../utils/otpService');

// Temporary OTP storage (use Redis in production)
const otpStore = new Map();

exports.sendOTP = async (req, res) => {
  try {
    const { empCode } = req.body;

    // Find employee
    const result = await pool.query(
      'SELECT id, emp_code, name, contact FROM Employees WHERE emp_code = $1 AND status = $2',
      [empCode, 'Active']
    );

    if (result.rows.length === 0) {
      return res.status(404).json({ error: 'Employee not found' });
    }

    const employee = result.rows[0];
    const otp = otpService.generateOTP();
    
    // Store OTP with 5 minute expiry
    otpStore.set(empCode, {
      otp,
      expiresAt: Date.now() + 5 * 60 * 1000
    });

    // Send OTP
    await otpService.sendOTP(employee.contact, otp);

    res.json({
      success: true,
      message: 'OTP sent successfully',
      empId: employee.id
    });
  } catch (error) {
    console.error('Send OTP Error:', error);
    res.status(500).json({ error: 'Failed to send OTP' });
  }
};

exports.verifyOTP = async (req, res) => {
  try {
    const { empCode, otp } = req.body;

    // Check OTP
    const stored = otpStore.get(empCode);
    if (!stored || stored.otp !== otp) {
      return res.status(401).json({ error: 'Invalid OTP' });
    }

    if (Date.now() > stored.expiresAt) {
      otpStore.delete(empCode);
      return res.status(401).json({ error: 'OTP expired' });
    }

    // Get employee details
    const result = await pool.query(
      `SELECT e.id, e.emp_code, e.name, e.contact, e.designation,
              e.team_leader_id, e.manager_id
       FROM Employees e
       WHERE e.emp_code = $1`,
      [empCode]
    );

    const employee = result.rows[0];

    // Generate JWT token
    const token = jwt.sign(
      {
        empId: employee.id,
        empCode: employee.emp_code,
        designation: employee.designation
      },
      process.env.JWT_SECRET,
      { expiresIn: '7d' }
    );

    // Clear OTP
    otpStore.delete(empCode);

    res.json({
      success: true,
      token,
      employee: {
        id: employee.id,
        name: employee.name,
        empCode: employee.emp_code,
        designation: employee.designation,
        contact: employee.contact
      }
    });
  } catch (error) {
    console.error('Verify OTP Error:', error);
    res.status(500).json({ error: 'Failed to verify OTP' });
  }
};
```

**4. `src/middleware/auth.js`**
```javascript
const jwt = require('jsonwebtoken');

exports.authenticateToken = (req, res, next) => {
  const authHeader = req.headers['authorization'];
  const token = authHeader && authHeader.split(' ')[1];

  if (!token) {
    return res.status(401).json({ error: 'Access token required' });
  }

  jwt.verify(token, process.env.JWT_SECRET, (err, user) => {
    if (err) {
      return res.status(403).json({ error: 'Invalid or expired token' });
    }
    req.user = user;
    next();
  });
};

exports.isDriver = (req, res, next) => {
  if (req.user.designation !== 'Driver') {
    return res.status(403).json({ error: 'Driver access only' });
  }
  next();
};

exports.isTeamLead = (req, res, next) => {
  const allowedRoles = ['Team Lead', 'Manager', 'Admin'];
  if (!allowedRoles.includes(req.user.designation)) {
    return res.status(403).json({ error: 'Team Lead access required' });
  }
  next();
};
```

**Deliverables:**
- ✅ OTP send endpoint: `POST /api/auth/send-otp`
- ✅ OTP verify endpoint: `POST /api/auth/verify-otp`
- ✅ JWT authentication middleware
- ✅ Role-based access control

---

#### Week 4: Core API Endpoints

**Goal:** Implement main business logic APIs

**1. Deployment APIs (`src/controllers/deploymentController.js`)**

```javascript
const pool = require('../config/database');

exports.scanVehicleQR = async (req, res) => {
  try {
    const { vinId } = req.params;

    const result = await pool.query(
      `SELECT v.id, v.vin_id, v.reg_no, v.model_oem, v.status,
              l.title as location, v.handler_emp_id
       FROM Vehicles v
       LEFT JOIN Locations l ON v.location_id = l.id
       WHERE v.vin_id = $1`,
      [vinId]
    );

    if (result.rows.length === 0) {
      return res.status(404).json({ error: 'Vehicle not found' });
    }

    const vehicle = result.rows[0];

    // Check if vehicle is available
    if (vehicle.status !== 'Idle' && vehicle.status !== 'Running') {
      return res.status(400).json({
        error: 'Vehicle not available',
        status: vehicle.status
      });
    }

    res.json({
      success: true,
      vehicle
    });
  } catch (error) {
    console.error('Scan Vehicle Error:', error);
    res.status(500).json({ error: 'Failed to scan vehicle' });
  }
};

exports.createDeployment = async (req, res) => {
  const client = await pool.connect();
  
  try {
    const { vehicleId, clientId, date, startTime, comments } = req.body;
    const driverId = req.user.empId;

    await client.query('BEGIN');

    // Get driver's team lead
    const driverResult = await client.query(
      'SELECT team_leader_id FROM Employees WHERE id = $1',
      [driverId]
    );
    const teamLeadId = driverResult.rows[0].team_leader_id;

    // Create deployment
    const deploymentResult = await client.query(
      `INSERT INTO Deployments 
       (driver_id, vehicle_id, client_id, date, team_lead_id, 
        deployment_type, start_time, comments)
       VALUES ($1, $2, $3, $4, $5, $6, $7, $8)
       RETURNING id`,
      [driverId, vehicleId, clientId, date, teamLeadId, 'Regular', startTime, comments]
    );

    const deploymentId = deploymentResult.rows[0].id;

    // Update vehicle status
    await client.query(
      'UPDATE Vehicles SET status = $1 WHERE id = $2',
      ['Running', vehicleId]
    );

    await client.query('COMMIT');

    res.json({
      success: true,
      message: 'Deployment created successfully',
      deploymentId
    });
  } catch (error) {
    await client.query('ROLLBACK');
    console.error('Create Deployment Error:', error);
    res.status(500).json({ error: 'Failed to create deployment' });
  } finally {
    client.release();
  }
};

exports.getMyDeployments = async (req, res) => {
  try {
    const driverId = req.user.empId;
    const { status = 'active' } = req.query;

    let query = `
      SELECT d.id, d.date, d.start_time, d.end_time, d.kilometers_driven,
             d.deployment_type, d.client_ref_id, d.comments,
             v.reg_no as vehicle_reg_no, v.model_oem,
             c.name as client_name,
             e.name as team_lead_name
      FROM Deployments d
      JOIN Vehicles v ON d.vehicle_id = v.id
      JOIN Clients c ON d.client_id = c.id
      LEFT JOIN Employees e ON d.team_lead_id = e.id
      WHERE d.driver_id = $1
    `;

    if (status === 'active') {
      query += ' AND d.end_time IS NULL';
    } else {
      query += ' AND d.end_time IS NOT NULL';
    }

    query += ' ORDER BY d.date DESC, d.start_time DESC LIMIT 50';

    const result = await pool.query(query, [driverId]);

    res.json({
      success: true,
      deployments: result.rows
    });
  } catch (error) {
    console.error('Get Deployments Error:', error);
    res.status(500).json({ error: 'Failed to fetch deployments' });
  }
};
```

**2. Attendance APIs (`src/controllers/attendanceController.js`)**

```javascript
const pool = require('../config/database');

exports.punchIn = async (req, res) => {
  try {
    const { latitude, longitude, locationId } = req.body;
    const empId = req.user.empId;

    // Check if already punched in today
    const checkResult = await pool.query(
      `SELECT attendance_id FROM Attendance
       WHERE emp_id = $1 
       AND DATE(start_datetime) = CURRENT_DATE
       AND end_datetime IS NULL`,
      [empId]
    );

    if (checkResult.rows.length > 0) {
      return res.status(400).json({
        error: 'Already punched in',
        attendanceId: checkResult.rows[0].attendance_id
      });
    }

    // Create attendance record
    const result = await pool.query(
      `INSERT INTO Attendance (emp_id, start_datetime, location_id)
       VALUES ($1, NOW(), $2)
       RETURNING attendance_id, start_datetime`,
      [empId, locationId]
    );

    // TODO: Store GPS coordinates in separate table for audit

    res.json({
      success: true,
      message: 'Punch in successful',
      attendance: result.rows[0]
    });
  } catch (error) {
    console.error('Punch In Error:', error);
    res.status(500).json({ error: 'Failed to punch in' });
  }
};

exports.punchOut = async (req, res) => {
  try {
    const { latitude, longitude } = req.body;
    const empId = req.user.empId;

    // Find active attendance
    const result = await pool.query(
      `UPDATE Attendance
       SET end_datetime = NOW()
       WHERE emp_id = $1 
       AND DATE(start_datetime) = CURRENT_DATE
       AND end_datetime IS NULL
       RETURNING attendance_id, start_datetime, end_datetime`,
      [empId]
    );

    if (result.rows.length === 0) {
      return res.status(400).json({ error: 'No active attendance found' });
    }

    const attendance = result.rows[0];
    const duration = calculateDuration(attendance.start_datetime, attendance.end_datetime);

    res.json({
      success: true,
      message: 'Punch out successful',
      attendance: {
        ...attendance,
        duration
      }
    });
  } catch (error) {
    console.error('Punch Out Error:', error);
    res.status(500).json({ error: 'Failed to punch out' });
  }
};

exports.getMyStatus = async (req, res) => {
  try {
    const empId = req.user.empId;

    const result = await pool.query(
      `SELECT a.attendance_id, a.start_datetime, a.end_datetime,
              l.title as location
       FROM Attendance a
       LEFT JOIN Locations l ON a.location_id = l.id
       WHERE a.emp_id = $1 
       AND DATE(a.start_datetime) = CURRENT_DATE`,
      [empId]
    );

    if (result.rows.length === 0) {
      return res.json({
        success: true,
        status: 'not_punched_in'
      });
    }

    const attendance = result.rows[0];
    
    res.json({
      success: true,
      status: attendance.end_datetime ? 'punched_out' : 'active',
      attendance
    });
  } catch (error) {
    console.error('Get Status Error:', error);
    res.status(500).json({ error: 'Failed to fetch status' });
  }
};

function calculateDuration(start, end) {
  const diff = new Date(end) - new Date(start);
  const hours = Math.floor(diff / (1000 * 60 * 60));
  const minutes = Math.floor((diff % (1000 * 60 * 60)) / (1000 * 60));
  return { hours, minutes, totalMinutes: Math.floor(diff / (1000 * 60)) };
}
```

**3. Routes Setup (`src/routes/index.js`)**

```javascript
const express = require('express');
const router = express.Router();
const { authenticateToken, isDriver } = require('../middleware/auth');

// Auth routes (no authentication required)
const authController = require('../controllers/authController');
router.post('/auth/send-otp', authController.sendOTP);
router.post('/auth/verify-otp', authController.verifyOTP);

// Protected routes
const deploymentController = require('../controllers/deploymentController');
const attendanceController = require('../controllers/attendanceController');
const vehicleController = require('../controllers/vehicleController');

// Deployments
router.get('/vehicles/qr/:vinId', authenticateToken, deploymentController.scanVehicleQR);
router.post('/deployments', authenticateToken, isDriver, deploymentController.createDeployment);
router.get('/deployments/my', authenticateToken, deploymentController.getMyDeployments);

// Attendance
router.post('/attendance/punch-in', authenticateToken, attendanceController.punchIn);
router.post('/attendance/punch-out', authenticateToken, attendanceController.punchOut);
router.get('/attendance/status', authenticateToken, attendanceController.getMyStatus);

// Master data
router.get('/clients', authenticateToken, require('../controllers/clientController').getAll);
router.get('/locations', authenticateToken, require('../controllers/locationController').getAll);

module.exports = router;
```

**4. Main Server (`src/server.js`)**

```javascript
require('dotenv').config();
const express = require('express');
const cors = require('cors');
const helmet = require('helmet');
const routes = require('./routes');

const app = express();

// Middleware
app.use(helmet());
app.use(cors());
app.use(express.json());
app.use(express.urlencoded({ extended: true }));

// Routes
app.use('/api', routes);

// Health check
app.get('/health', (req, res) => {
  res.json({ status: 'OK', timestamp: new Date() });
});

// Error handler
app.use((err, req, res, next) => {
  console.error(err.stack);
  res.status(500).json({
    error: 'Internal server error',
    message: process.env.NODE_ENV === 'development' ? err.message : undefined
  });
});

const PORT = process.env.PORT || 3000;
app.listen(PORT, () => {
  console.log(`🚀 Server running on port ${PORT}`);
  console.log(`Environment: ${process.env.NODE_ENV || 'development'}`);
});
```

**5. Environment Variables (`.env`)**

```env
# Database
DB_HOST=localhost
DB_PORT=5432
DB_NAME=ewego_dev
DB_USER=postgres
DB_PASSWORD=your_password

# JWT
JWT_SECRET=your_super_secret_jwt_key_change_this_in_production

# Twilio (for OTP)
TWILIO_ACCOUNT_SID=your_account_sid
TWILIO_AUTH_TOKEN=your_auth_token
TWILIO_PHONE_NUMBER=+1234567890

# Server
PORT=3000
NODE_ENV=development
```

**Deliverables:**
- ✅ Authentication endpoints working
- ✅ Deployment creation API
- ✅ Attendance punch in/out API
- ✅ Vehicle QR scanning API
- ✅ Postman collection for testing

---

### **Phase 2: Mobile App Development (Weeks 5-10) 📱**

#### Week 5-6: React Native Setup & Authentication

**Goal:** Create mobile app with login flow

```bash
# 1. Install Expo CLI
npm install -g expo-cli

# 2. Create new Expo project
expo init ewego-mobile
# Choose "blank (TypeScript)" template

cd ewego-mobile

# 3. Install dependencies
npm install @react-navigation/native @react-navigation/stack
npm install react-native-screens react-native-safe-area-context
npm install axios react-native-async-storage
npm install expo-camera expo-location expo-barcode-scanner
npm install formik yup  # Form handling

# 4. Start development
expo start
```

**Project Structure:**
```
ewego-mobile/
├── src/
│   ├── screens/
│   │   ├── LoginScreen.tsx
│   │   ├── DashboardScreen.tsx
│   │   ├── QRScannerScreen.tsx
│   │   ├── DeploymentFormScreen.tsx
│   │   ├── AttendanceScreen.tsx
│   │   └── DeploymentsListScreen.tsx
│   ├── components/
│   │   ├── StatCard.tsx
│   │   ├── ActionButton.tsx
│   │   ├── BottomNav.tsx
│   │   └── DeploymentCard.tsx
│   ├── navigation/
│   │   └── AppNavigator.tsx
│   ├── services/
│   │   ├── api.ts
│   │   ├── authService.ts
│   │   └── storageService.ts
│   ├── hooks/
│   │   ├── useAuth.ts
│   │   └── useLocation.ts
│   ├── contexts/
│   │   └── AuthContext.tsx
│   ├── types/
│   │   └── index.ts
│   └── utils/
│       ├── constants.ts
│       └── validators.ts
├── App.tsx
└── app.json
```

**Key Implementation Files:**

**1. API Service (`src/services/api.ts`)**

```typescript
import axios from 'axios';
import AsyncStorage from '@react-native-async-storage/async-storage';

const API_BASE_URL = 'http://YOUR_IP:3000/api';  // Change this

const api = axios.create({
  baseURL: API_BASE_URL,
  timeout: 10000,
  headers: {
    'Content-Type': 'application/json',
  },
});

// Request interceptor to add auth token
api.interceptors.request.use(
  async (config) => {
    const token = await AsyncStorage.getItem('authToken');
    if (token) {
      config.headers.Authorization = `Bearer ${token}`;
    }
    return config;
  },
  (error) => Promise.reject(error)
);

// Response interceptor for error handling
api.interceptors.response.use(
  (response) => response,
  async (error) => {
    if (error.response?.status === 401) {
      // Token expired, logout user
      await AsyncStorage.removeItem('authToken');
      // Navigate to login (implement in navigation context)
    }
    return Promise.reject(error);
  }
);

export default api;
```

**2. Auth Context (`src/contexts/AuthContext.tsx`)**

```typescript
import React, { createContext, useState, useEffect, useContext } from 'react';
import AsyncStorage from '@react-native-async-storage/async-storage';
import api from '../services/api';

interface User {
  id: number;
  name: string;
  empCode: string;
  designation: string;
}

interface AuthContextType {
  user: User | null;
  loading: boolean;
  login: (empCode: string, otp: string) => Promise<void>;
  logout: () => Promise<void>;
  sendOTP: (empCode: string) => Promise<void>;
}

const AuthContext = createContext<AuthContextType>({} as AuthContextType);

export const AuthProvider: React.FC = ({ children }) => {
  const [user, setUser] = useState<User | null>(null);
  const [loading, setLoading] = useState(true);

  useEffect(() => {
    loadUser();
  }, []);

  const loadUser = async () => {
    try {
      const token = await AsyncStorage.getItem('authToken');
      const userData = await AsyncStorage.getItem('user');
      
      if (token && userData) {
        setUser(JSON.parse(userData));
      }
    } catch (error) {
      console.error('Load user error:', error);
    } finally {
      setLoading(false);
    }
  };

  const sendOTP = async (empCode: string) => {
    const response = await api.post('/auth/send-otp', { empCode });
    if (!response.data.success) {
      throw new Error('Failed to send OTP');
    }
  };

  const login = async (empCode: string, otp: string) => {
    const response = await api.post('/auth/verify-otp', { empCode, otp });
    
    if (response.data.success) {
      await AsyncStorage.setItem('authToken', response.data.token);
      await AsyncStorage.setItem('user', JSON.stringify(response.data.employee));
      setUser(response.data.employee);
    }
  };

  const logout = async () => {
    await AsyncStorage.removeItem('authToken');
    await AsyncStorage.removeItem('user');
    setUser(null);
  };

  return (
    <AuthContext.Provider value={{ user, loading, login, logout, sendOTP }}>
      {children}
    </AuthContext.Provider>
  );
};

export const useAuth = () => useContext(AuthContext);
```

**3. Login Screen (`src/screens/LoginScreen.tsx`)**

```typescript
import React, { useState } from 'react';
import {
  View,
  Text,
  TextInput,
  TouchableOpacity,
  StyleSheet,
  ActivityIndicator,
  Alert,
} from 'react-native';
import { useAuth } from '../contexts/AuthContext';

export default function LoginScreen() {
  const [empCode, setEmpCode] = useState('');
  const [otp, setOtp] = useState('');
  const [otpSent, setOtpSent] = useState(false);
  const [loading, setLoading] = useState(false);
  
  const { login, sendOTP } = useAuth();

  const handleSendOTP = async () => {
    if (!empCode) {
      Alert.alert('Error', 'Please enter employee code');
      return;
    }

    setLoading(true);
    try {
      await sendOTP(empCode);
      setOtpSent(true);
      Alert.alert('Success', 'OTP sent to your registered mobile number');
    } catch (error) {
      Alert.alert('Error', 'Failed to send OTP. Please check employee code.');
    } finally {
      setLoading(false);
    }
  };

  const handleLogin = async () => {
    if (!otp) {
      Alert.alert('Error', 'Please enter OTP');
      return;
    }

    setLoading(true);
    try {
      await login(empCode, otp);
      // Navigation will happen automatically via AuthContext
    } catch (error) {
      Alert.alert('Error', 'Invalid OTP. Please try again.');
    } finally {
      setLoading(false);
    }
  };

  return (
    <View style={styles.container}>
      <View style={styles.header}>
        <Text style={styles.logo}>🚛</Text>
        <Text style={styles.title}>EV Logistics</Text>
        <Text style={styles.subtitle}>Deployment & Attendance</Text>
      </View>

      <View style={styles.form}>
        <Text style={styles.label}>Employee Code</Text>
        <TextInput
          style={styles.input}
          value={empCode}
          onChangeText={setEmpCode}
          placeholder="Enter your employee code"
          autoCapitalize="characters"
          editable={!otpSent}
        />

        {otpSent && (
          <>
            <Text style={styles.label}>OTP</Text>
            <TextInput
              style={styles.input}
              value={otp}
              onChangeText={setOtp}
              placeholder="Enter 6-digit OTP"
              keyboardType="number-pad"
              maxLength={6}
            />
          </>
        )}

        {loading ? (
          <ActivityIndicator size="large" color="#667eea" />
        ) : (
          <>
            {!otpSent ? (
              <TouchableOpacity style={styles.button} onPress={handleSendOTP}>
                <Text style={styles.buttonText}>Send OTP</Text>
              </TouchableOpacity>
            ) : (
              <>
                <TouchableOpacity style={styles.button} onPress={handleLogin}>
                  <Text style={styles.buttonText}>Login</Text>
                </TouchableOpacity>
                <TouchableOpacity
                  style={styles.linkButton}
                  onPress={() => setOtpSent(false)}
                >
                  <Text style={styles.linkText}>Change Employee Code</Text>
                </TouchableOpacity>
              </>
            )}
          </>
        )}
      </View>
    </View>
  );
}

const styles = StyleSheet.create({
  container: {
    flex: 1,
    backgroundColor: '#667eea',
    padding: 20,
    justifyContent: 'center',
  },
  header: {
    alignItems: 'center',
    marginBottom: 50,
  },
  logo: {
    fontSize: 80,
    marginBottom: 20,
  },
  title: {
    fontSize: 32,
    fontWeight: 'bold',
    color: 'white',
    marginBottom: 10,
  },
  subtitle: {
    fontSize: 16,
    color: 'rgba(255,255,255,0.9)',
  },
  form: {
    backgroundColor: 'white',
    borderRadius: 20,
    padding: 30,
  },
  label: {
    fontSize: 14,
    fontWeight: '600',
    marginBottom: 8,
    color: '#333',
  },
  input: {
    borderWidth: 2,
    borderColor: '#e0e0e0',
    borderRadius: 12,
    padding: 15,
    fontSize: 16,
    marginBottom: 20,
  },
  button: {
    backgroundColor: '#667eea',
    padding: 16,
    borderRadius: 12,
    alignItems: 'center',
  },
  buttonText: {
    color: 'white',
    fontSize: 16,
    fontWeight: '600',
  },
  linkButton: {
    marginTop: 15,
    alignItems: 'center',
  },
  linkText: {
    color: '#667eea',
    fontSize: 14,
  },
});
```

**Deliverables:**
- ✅ Login screen with OTP functionality
- ✅ Authentication context working
- ✅ Token storage and auto-login
- ✅ Navigation structure

---

#### Week 7-8: Core Features - QR & Deployments

**Goal:** Implement QR scanning and deployment creation

**1. QR Scanner Screen (`src/screens/QRScannerScreen.tsx`)**

```typescript
import React, { useState, useEffect } from 'react';
import { View, Text, StyleSheet, Alert, TouchableOpacity } from 'react-native';
import { BarCodeScanner } from 'expo-barcode-scanner';
import { useNavigation } from '@react-navigation/native';
import api from '../services/api';

export default function QRScannerScreen() {
  const [hasPermission, setHasPermission] = useState<boolean | null>(null);
  const [scanned, setScanned] = useState(false);
  const navigation = useNavigation();

  useEffect(() => {
    (async () => {
      const { status } = await BarCodeScanner.requestPermissionsAsync();
      setHasPermission(status === 'granted');
    })();
  }, []);

  const handleBarCodeScanned = async ({ type, data }: any) => {
    setScanned(true);
    
    try {
      // Assuming QR code contains VIN ID
      const response = await api.get(`/vehicles/qr/${data}`);
      
      if (response.data.success) {
        Alert.alert(
          'Vehicle Found',
          `${response.data.vehicle.reg_no} - ${response.data.vehicle.model_oem}`,
          [
            {
              text: 'Create Deployment',
              onPress: () => navigation.navigate('DeploymentForm', {
                vehicle: response.data.vehicle
              }),
            },
            {
              text: 'Scan Again',
              onPress: () => setScanned(false),
            },
          ]
        );
      }
    } catch (error) {
      Alert.alert('Error', 'Vehicle not found or unavailable');
      setScanned(false);
    }
  };

  if (hasPermission === null) {
    return <Text>Requesting camera permission...</Text>;
  }
  if (hasPermission === false) {
    return <Text>No access to camera</Text>;
  }

  return (
    <View style={styles.container}>
      <BarCodeScanner
        onBarCodeScanned={scanned ? undefined : handleBarCodeScanned}
        style={StyleSheet.absoluteFillObject}
      />
      
      <View style={styles.overlay}>
        <View style={styles.scanArea} />
        <Text style={styles.instructions}>
          Position QR code within the frame
        </Text>
      </View>

      {scanned && (
        <TouchableOpacity
          style={styles.rescanButton}
          onPress={() => setScanned(false)}
        >
          <Text style={styles.rescanText}>Tap to Scan Again</Text>
        </TouchableOpacity>
      )}
    </View>
  );
}

const styles = StyleSheet.create({
  container: {
    flex: 1,
    backgroundColor: 'black',
  },
  overlay: {
    ...StyleSheet.absoluteFillObject,
    justifyContent: 'center',
    alignItems: 'center',
  },
  scanArea: {
    width: 250,
    height: 250,
    borderWidth: 3,
    borderColor: 'white',
    borderRadius: 20,
  },
  instructions: {
    color: 'white',
    fontSize: 16,
    marginTop: 30,
    textAlign: 'center',
    paddingHorizontal: 40,
  },
  rescanButton: {
    position: 'absolute',
    bottom: 50,
    left: 20,
    right: 20,
    backgroundColor: 'white',
    padding: 15,
    borderRadius: 10,
    alignItems: 'center',
  },
  rescanText: {
    color: '#667eea',
    fontSize: 16,
    fontWeight: '600',
  },
});
```

**2. Deployment Form Screen**

(Similar to your demo, but with real API integration)

```typescript
// Implement form with Formik
// Connect to POST /api/deployments endpoint
// Handle success/error states
// Navigate back to dashboard on success
```

**Deliverables:**
- ✅ QR scanner working with camera
- ✅ Vehicle validation API integration
- ✅ Deployment creation form
- ✅ Success/error handling

---

#### Week 9-10: Attendance & Polish

**Goal:** GPS-based attendance and UI polish

**1. Attendance Screen with GPS**

```typescript
import * as Location from 'expo-location';

// Request location permissions
const { status } = await Location.requestForegroundPermissionsAsync();

// Get current location
const location = await Location.getCurrentPositionAsync({
  accuracy: Location.Accuracy.High
});

// Check if within geofence (implement haversine distance)
const distance = calculateDistance(
  location.coords.latitude,
  location.coords.longitude,
  parkingHub.latitude,
  parkingHub.longitude
);

if (distance > 100) { // 100 meters tolerance
  Alert.alert('Location Error', 'You must be at the parking hub to punch in');
  return;
}

// Proceed with punch in
await api.post('/attendance/punch-in', {
  latitude: location.coords.latitude,
  longitude: location.coords.longitude,
  locationId: parkingHub.id
});
```

**Deliverables:**
- ✅ GPS location capture
- ✅ Geofencing validation
- ✅ Punch in/out working
- ✅ Duration tracking
- ✅ UI polish and animations

---

### **Phase 3: Testing & Deployment (Weeks 11-12) 🚀**

#### Week 11: Testing

**Backend Testing:**
- ✅ Write unit tests (Jest)
- ✅ API integration tests (Supertest)
- ✅ Load testing (k6 or Artillery)
- ✅ Security audit

**Mobile Testing:**
- ✅ iOS simulator testing
- ✅ Android emulator testing
- ✅ Real device testing
- ✅ Offline behavior testing
- ✅ GPS accuracy testing

**Test Coverage Goals:**
- Backend APIs: 80%+ coverage
- Critical user flows: 100% tested

#### Week 12: Deployment

**Backend Deployment:**

1. **Choose hosting:**
   - **AWS** (EC2 + RDS)
   - **DigitalOcean** (Droplet + Managed PostgreSQL)
   - **Heroku** (easiest, more expensive)

2. **Setup production database:**
```bash
# Provision PostgreSQL instance
# Load production schema
# Migrate existing data
# Set up backups (daily automated)
```

3. **Deploy API:**
```bash
# Configure PM2 for process management
npm install -g pm2
pm2 start src/server.js --name ewego-api
pm2 startup
pm2 save

# Setup Nginx reverse proxy
# Configure SSL certificate (Let's Encrypt)
# Set up monitoring (PM2 Plus or Datadog)
```

**Mobile App Deployment:**

**Option A: Expo EAS Build (Recommended)**
```bash
# Install EAS CLI
npm install -g eas-cli

# Configure
eas build:configure

# Build for iOS and Android
eas build --platform all

# Submit to stores
eas submit --platform ios
eas submit --platform android
```

**Option B: Manual Build**
- Eject from Expo
- Build with Xcode (iOS) and Android Studio
- Prepare store listings
- Submit for review

**Deliverables:**
- ✅ Backend API live on production server
- ✅ Database secured and backed up
- ✅ Mobile app on TestFlight (iOS) and internal testing (Android)
- ✅ Monitoring and logging set up

---

## 📊 Database Schema Enhancements

### Required Additions to Your Schema

**1. Add GPS Tracking Table:**

```sql
CREATE TABLE AttendanceGPS (
    id SERIAL PRIMARY KEY,
    attendance_id INT NOT NULL,
    latitude DECIMAL(10, 8),
    longitude DECIMAL(11, 8),
    accuracy DECIMAL(5, 2),
    captured_at TIMESTAMP DEFAULT NOW(),
    FOREIGN KEY (attendance_id) REFERENCES Attendance(attendance_id)
);
```

**2. Add User Authentication Table:**

```sql
CREATE TABLE UserAuthentication (
    id SERIAL PRIMARY KEY,
    emp_id INT UNIQUE NOT NULL,
    otp_secret VARCHAR(255),
    last_otp_sent TIMESTAMP,
    failed_attempts INT DEFAULT 0,
    locked_until TIMESTAMP,
    FOREIGN KEY (emp_id) REFERENCES Employees(id)
);
```

**3. Add Push Notification Tokens:**

```sql
CREATE TABLE DeviceTokens (
    id SERIAL PRIMARY KEY,
    emp_id INT NOT NULL,
    token VARCHAR(255) NOT NULL,
    platform VARCHAR(20), -- 'ios' or 'android'
    created_at TIMESTAMP DEFAULT NOW(),
    last_used TIMESTAMP DEFAULT NOW(),
    FOREIGN KEY (emp_id) REFERENCES Employees(id)
);
```

**4. Add Audit Log:**

```sql
CREATE TABLE AuditLog (
    id SERIAL PRIMARY KEY,
    emp_id INT,
    action VARCHAR(100),
    entity_type VARCHAR(50),
    entity_id INT,
    old_value JSONB,
    new_value JSONB,
    ip_address VARCHAR(45),
    created_at TIMESTAMP DEFAULT NOW(),
    FOREIGN KEY (emp_id) REFERENCES Employees(id)
);
```

---

## 🔐 Security Checklist

### Must-Have Security Measures

- [ ] **HTTPS Only** - SSL certificate installed
- [ ] **JWT Expiration** - Tokens expire after 7 days
- [ ] **Rate Limiting** - Max 100 requests/minute per IP
- [ ] **Input Validation** - All inputs sanitized
- [ ] **SQL Injection Protection** - Parameterized queries only
- [ ] **OTP Expiration** - OTPs valid for 5 minutes only
- [ ] **Failed Login Lockout** - Lock account after 5 failed attempts
- [ ] **GPS Spoofing Detection** - Check accuracy and timestamp
- [ ] **API Key Rotation** - Rotate keys every 90 days
- [ ] **Database Encryption** - Encrypt sensitive fields
- [ ] **Backup Strategy** - Daily automated backups
- [ ] **Environment Variables** - Never commit secrets to git
- [ ] **CORS Configuration** - Whitelist specific origins only
- [ ] **Helmet.js** - Security headers configured

---

## 💰 Cost Estimation

### Monthly Operational Costs (Estimated)

| Service | Provider | Cost/Month |
|---------|----------|------------|
| **Backend Server** | DigitalOcean Droplet (2GB RAM) | $12 |
| **Database** | DigitalOcean Managed PostgreSQL | $15 |
| **OTP Service** | Twilio SMS (500 OTPs/month) | $15 |
| **File Storage** | AWS S3 (10GB) | $1 |
| **Domain & SSL** | Namecheap + Let's Encrypt | $1 |
| **Monitoring** | Uptime Robot (Free tier) | $0 |
| **Total** | | **~$44/month** |

**One-Time Costs:**
- Apple Developer Account: $99/year
- Google Play Developer: $25 one-time
- Initial Development: 300-400 hours (if outsourced: $5000-15000)

---

## 📅 Realistic Timeline

### Aggressive Timeline (With dedicated developer)

| Phase | Duration | Tasks |
|-------|----------|-------|
| **Backend Development** | 4 weeks | Database, APIs, Authentication, Testing |
| **Mobile Development** | 6 weeks | UI, Features, Integration, Testing |
| **Testing & QA** | 2 weeks | Bug fixes, Performance optimization |
| **Deployment** | 1 week | Server setup, App store submission |
| **Total** | **13 weeks** | **~3 months** |

### Conservative Timeline (Part-time or learning curve)

| Phase | Duration |
|-------|----------|
| **Backend Development** | 6-8 weeks |
| **Mobile Development** | 8-10 weeks |
| **Testing & QA** | 3-4 weeks |
| **Deployment** | 2 weeks |
| **Total** | **5-6 months** |

---

## 🎓 Learning Resources

### If Building In-House

**Backend (Node.js):**
- [Node.js Official Docs](https://nodejs.org/docs)
- [Express.js Guide](https://expressjs.com/en/guide/routing.html)
- [PostgreSQL Tutorial](https://www.postgresqltutorial.com/)

**Mobile (React Native):**
- [React Native Docs](https://reactnative.dev/docs/getting-started)
- [Expo Documentation](https://docs.expo.dev/)
- [React Navigation](https://reactnavigation.org/docs/getting-started)

**Authentication:**
- [JWT.io](https://jwt.io/introduction)
- [Twilio SMS Quickstart](https://www.twilio.com/docs/sms/quickstart)

---

## 🚨 Critical Decisions Needed

### Before Starting Development

1. **Tech Stack Confirmation:**
   - [ ] React Native Expo OR Flutter OR PWA?
   
2. **OTP Provider:**
   - [ ] Twilio ($15/mo) OR AWS SNS (cheaper) OR Firebase (free tier)
   
3. **Hosting Provider:**
   - [ ] AWS OR DigitalOcean OR Heroku
   
4. **Development Approach:**
   - [ ] In-house development OR Outsource OR Hybrid
   
5. **Timeline:**
   - [ ] Aggressive (3 months) OR Conservative (6 months)
   
6. **Budget:**
   - [ ] Development budget confirmed
   - [ ] Operational budget ($50/mo minimum) confirmed

---

## 📞 Next Steps

### Immediate Actions Required

**Week 1 Actions:**

1. **Decision Making** (Day 1-2)
   - [ ] Choose technology stack
   - [ ] Confirm budget and timeline
   - [ ] Identify development team (internal or external)

2. **Environment Setup** (Day 3-5)
   - [ ] Install PostgreSQL locally
   - [ ] Load existing schema and data
   - [ ] Set up development tools (VS Code, Postman, Git)
   
3. **Account Creation** (Day 6-7)
   - [ ] Create Twilio account (or AWS account)
   - [ ] Create GitHub repository
   - [ ] Create DigitalOcean/AWS account
   - [ ] Set up monitoring tools

**Week 2 Actions:**
- [ ] Start backend development (follow Week 1-4 plan)
- [ ] Set up CI/CD pipeline (GitHub Actions)
- [ ] Create API documentation (Postman + Swagger)

---

## 🎯 Success Metrics

### KPIs to Track Post-Launch

**Technical Metrics:**
- API response time < 500ms (95th percentile)
- App crash rate < 1%
- GPS accuracy within 50 meters
- 99.5% uptime

**Business Metrics:**
- Daily active users (drivers using the app)
- Deployment creation success rate > 95%
- Attendance punch-in compliance > 90%
- Average time to create deployment < 2 minutes

---

## 📝 Conclusion

This plan provides a complete roadmap to transform your demo into a production application. The recommended approach is:

1. **Start with Backend** (Weeks 1-4)
2. **Build Mobile App** (Weeks 5-10)
3. **Test & Deploy** (Weeks 11-12)

**Total Timeline:** 12 weeks (3 months) with dedicated development  
**Total Cost:** $5,000-15,000 development + $44/month operational

### Key Success Factors:
✅ Follow the phased approach strictly  
✅ Test each component before moving forward  
✅ Use existing database schema (already well-designed)  
✅ Start with MVP features, add advanced features later  
✅ Prioritize security from day 1

---

**Questions or Need Clarification?**

Let me know which specific section you'd like me to expand on, or if you need help with:
- Choosing between technology options
- Setting up development environment
- Finding developers to hire
- Cost optimization strategies
- Alternative approaches for specific requirements

I can also provide:
- Complete code repositories for backend/mobile
- Docker setup for easier deployment
- Database migration scripts
- Testing frameworks
- CI/CD pipeline configuration

**Ready to start? Let me know your chosen tech stack and I'll create the initial project structure for you!** 🚀
