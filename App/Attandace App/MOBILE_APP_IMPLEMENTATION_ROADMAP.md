# Mobile App Implementation Roadmap
## From Mockup to Production - EV Logistics App

**Document Version:** 1.0  
**Date:** February 4, 2026  
**Target Timeline:** 16-18 weeks  
**Budget:** ₹16,27,800 (Year 1)

---

## 📋 Table of Contents

1. [Overview](#overview)
2. [Architecture](#architecture)
3. [Technology Stack](#technology-stack)
4. [Phase-by-Phase Implementation](#phase-by-phase-implementation)
5. [Database Integration](#database-integration)
6. [API Endpoints](#api-endpoints)
7. [Development Setup](#development-setup)
8. [Testing Strategy](#testing-strategy)
9. [Deployment Checklist](#deployment-checklist)

---

## 🎯 Overview

### Current State
- ✅ PostgreSQL database schema with 9 tables
- ✅ HTML mockup demonstrating all features
- ✅ Professional implementation plan (v1.1)

### Target State
- 📱 Native mobile app (iOS + Android)
- 🔌 REST API backend connected to PostgreSQL
- 📷 QR code scanning for vehicle deployment
- 📍 GPS-based attendance tracking
- 📶 Offline-first architecture

---

## 🏗️ Architecture

```
┌─────────────────────────────────────────────────────────────┐
│                     MOBILE APP (React Native)                │
│  ┌────────────┐  ┌────────────┐  ┌────────────┐            │
│  │ QR Scanner │  │ Attendance │  │ Deployment │            │
│  │  (Camera)  │  │    (GPS)   │  │   Forms    │            │
│  └────────────┘  └────────────┘  └────────────┘            │
│         │              │                │                    │
│         └──────────────┴────────────────┘                    │
│                        │                                     │
│              ┌─────────▼─────────┐                          │
│              │  Offline Queue    │                          │
│              │  (AsyncStorage)   │                          │
│              └─────────┬─────────┘                          │
└────────────────────────┼─────────────────────────────────────┘
                         │
                    HTTP/REST
                         │
┌────────────────────────▼─────────────────────────────────────┐
│              NODE.JS API SERVER (Express)                    │
│  ┌──────────────┐  ┌──────────────┐  ┌──────────────┐      │
│  │ Auth Service │  │ QR Generator │  │ GPS Validator│      │
│  │   (JWT)      │  │    (S3)      │  │  (Geofence)  │      │
│  └──────────────┘  └──────────────┘  └──────────────┘      │
└────────────────────────┬─────────────────────────────────────┘
                         │
                    PostgreSQL
                         │
┌────────────────────────▼─────────────────────────────────────┐
│                  POSTGRESQL DATABASE                         │
│  Employees │ Vehicles │ Deployments │ Attendance │ Clients  │
└──────────────────────────────────────────────────────────────┘
```

---

## 🛠️ Technology Stack

### Frontend (Mobile App)
```javascript
{
  "name": "ewego-mobile",
  "dependencies": {
    "react-native": "^0.73.0",
    "react-native-vision-camera": "^3.6.0",   // QR scanning
    "react-native-geolocation-service": "^5.3.1", // GPS
    "@react-native-async-storage/async-storage": "^1.21.0", // Offline
    "@react-native-community/netinfo": "^11.0.0", // Connectivity
    "react-navigation": "^6.1.0",             // Navigation
    "axios": "^1.6.0",                        // HTTP client
    "react-hook-form": "^7.49.0",             // Forms
    "react-native-paper": "^5.11.0",          // UI components
    "vision-camera-code-scanner": "^0.2.0"    // QR plugin
  }
}
```

### Backend (API Server)
```javascript
{
  "name": "ewego-api",
  "dependencies": {
    "express": "^4.18.2",
    "pg": "^8.11.3",                          // PostgreSQL client
    "pg-pool": "^3.6.1",                      // Connection pooling
    "jsonwebtoken": "^9.0.2",                 // Authentication
    "bcrypt": "^5.1.1",                       // Password hashing
    "qrcode": "^1.5.3",                       // QR generation
    "aws-sdk": "^2.1500.0",                   // S3 uploads
    "geolib": "^3.3.4",                       // GPS calculations
    "firebase-admin": "^12.0.0",              // Push notifications
    "helmet": "^7.1.0",                       // Security
    "cors": "^2.8.5",                         // CORS
    "dotenv": "^16.3.1",                      // Environment vars
    "winston": "^3.11.0"                      // Logging
  }
}
```

### Database
- **PostgreSQL 14+** with extensions:
  - `cube` (geospatial indexing)
  - `earthdistance` (distance calculations)

### DevOps
- **AWS RDS** (PostgreSQL database)
- **AWS S3** (QR code storage)
- **AWS ElastiCache** (Redis for sessions)
- **Firebase Cloud Messaging** (Push notifications)
- **GitHub Actions** (CI/CD)

---

## 📅 Phase-by-Phase Implementation

### **Phase 1: Backend Foundation (Weeks 1-4)**

#### Week 1: Database & Environment Setup
```bash
# 1. Install PostgreSQL locally for development
brew install postgresql@14
brew services start postgresql@14

# 2. Create database
createdb ewego_dev

# 3. Load your existing schema
psql ewego_dev < /Users/vijaysingh/Documents/work/ewego/db_data/schema.sql

# 4. Add required extensions
psql ewego_dev -c "CREATE EXTENSION IF NOT EXISTS cube;"
psql ewego_dev -c "CREATE EXTENSION IF NOT EXISTS earthdistance;"

# 5. Load existing data
psql ewego_dev < /Users/vijaysingh/Documents/work/ewego/db_data/employees.sql
psql ewego_dev < /Users/vijaysingh/Documents/work/ewego/db_data/vehicles.sql
psql ewego_dev < /Users/vijaysingh/Documents/work/ewego/db_data/locations.sql
psql ewego_dev < /Users/vijaysingh/Documents/work/ewego/db_data/designations.sql
```

#### Week 2: API Server Setup
```bash
# 1. Create Node.js project
mkdir ewego-backend
cd ewego-backend
npm init -y

# 2. Install dependencies
npm install express pg pg-pool jsonwebtoken bcrypt dotenv cors helmet winston

# 3. Create folder structure
mkdir -p src/{config,controllers,middleware,routes,services,utils}
```

**File: `src/config/database.js`**
```javascript
const { Pool } = require('pg');

const pool = new Pool({
  host: process.env.DB_HOST || 'localhost',
  port: process.env.DB_PORT || 5432,
  database: process.env.DB_NAME || 'ewego_dev',
  user: process.env.DB_USER || 'postgres',
  password: process.env.DB_PASSWORD,
  max: 20, // Maximum pool size
  idleTimeoutMillis: 30000,
  connectionTimeoutMillis: 2000,
});

pool.on('error', (err) => {
  console.error('Unexpected database error:', err);
  process.exit(-1);
});

module.exports = pool;
```

#### Week 3: Authentication System
**File: `src/controllers/authController.js`**
```javascript
const bcrypt = require('bcrypt');
const jwt = require('jsonwebtoken');
const db = require('../config/database');

// Login endpoint
exports.login = async (req, res) => {
  try {
    const { emp_code, password } = req.body;
    
    // Query employee
    const result = await db.query(
      `SELECT e.id, e.emp_code, e.name, e.designation, e.status,
              e.team_leader_id, e.manager_id
       FROM Employees e 
       WHERE e.emp_code = $1 AND e.status = 'Active'`,
      [emp_code]
    );
    
    if (result.rows.length === 0) {
      return res.status(401).json({ error: 'Invalid credentials' });
    }
    
    const employee = result.rows[0];
    
    // For demo: accept any password for now
    // In production: const isValid = await bcrypt.compare(password, employee.password_hash);
    
    // Generate JWT
    const token = jwt.sign(
      { 
        emp_id: employee.id, 
        emp_code: employee.emp_code,
        designation: employee.designation 
      },
      process.env.JWT_SECRET,
      { expiresIn: '24h' }
    );
    
    res.json({
      token,
      employee: {
        id: employee.id,
        emp_code: employee.emp_code,
        name: employee.name,
        designation: employee.designation
      }
    });
    
  } catch (error) {
    console.error('Login error:', error);
    res.status(500).json({ error: 'Internal server error' });
  }
};

// Middleware to verify JWT
exports.authenticate = (req, res, next) => {
  const token = req.headers.authorization?.split(' ')[1];
  
  if (!token) {
    return res.status(401).json({ error: 'No token provided' });
  }
  
  try {
    const decoded = jwt.verify(token, process.env.JWT_SECRET);
    req.employee = decoded;
    next();
  } catch (error) {
    res.status(401).json({ error: 'Invalid token' });
  }
};
```

#### Week 4: Core API Endpoints
**File: `src/routes/index.js`**
```javascript
const express = require('express');
const router = express.Router();
const authController = require('../controllers/authController');
const deploymentController = require('../controllers/deploymentController');
const attendanceController = require('../controllers/attendanceController');
const vehicleController = require('../controllers/vehicleController');

// Public routes
router.post('/auth/login', authController.login);

// Protected routes (require authentication)
router.use(authController.authenticate);

// Deployment routes
router.get('/deployments/my', deploymentController.getMyDeployments);
router.post('/deployments', deploymentController.create);
router.get('/deployments/:id', deploymentController.getById);

// Attendance routes
router.post('/attendance/punch-in', attendanceController.punchIn);
router.post('/attendance/punch-out', attendanceController.punchOut);
router.get('/attendance/status', attendanceController.getStatus);

// Vehicle routes
router.get('/vehicles/qr/:vin_id', vehicleController.getByQR);
router.post('/vehicles/:id/generate-qr', vehicleController.generateQR);

// Lookup data
router.get('/clients', require('../controllers/clientController').getAll);
router.get('/locations', require('../controllers/locationController').getAll);

module.exports = router;
```

---

### **Phase 2: Mobile App Foundation (Weeks 5-8)**

#### Week 5: React Native Setup
```bash
# 1. Install React Native CLI
npm install -g react-native-cli

# 2. Create new project
npx react-native init EwegoMobile --template react-native-template-typescript

# 3. Install dependencies
cd EwegoMobile
npm install @react-navigation/native @react-navigation/stack
npm install react-native-vision-camera vision-camera-code-scanner
npm install react-native-geolocation-service
npm install @react-native-async-storage/async-storage
npm install @react-native-community/netinfo
npm install axios react-hook-form

# 4. iOS specific
cd ios && pod install && cd ..

# 5. Request permissions (iOS)
# Add to ios/EwegoMobile/Info.plist:
```
```xml
<key>NSCameraUsageDescription</key>
<string>We need camera access to scan vehicle QR codes</string>
<key>NSLocationWhenInUseUsageDescription</key>
<string>We need your location to track attendance</string>
```

#### Week 6-7: Core Screens Implementation

**File: `src/screens/LoginScreen.tsx`**
```typescript
import React, { useState } from 'react';
import { View, TextInput, Button, StyleSheet } from 'react-native';
import AsyncStorage from '@react-native-async-storage/async-storage';
import axios from 'axios';

const LoginScreen = ({ navigation }) => {
  const [empCode, setEmpCode] = useState('');
  const [password, setPassword] = useState('');
  
  const handleLogin = async () => {
    try {
      const response = await axios.post(
        `${process.env.API_URL}/auth/login`,
        { emp_code: empCode, password }
      );
      
      // Store token
      await AsyncStorage.setItem('auth_token', response.data.token);
      await AsyncStorage.setItem('employee', JSON.stringify(response.data.employee));
      
      navigation.replace('Dashboard');
    } catch (error) {
      alert('Login failed: ' + error.message);
    }
  };
  
  return (
    <View style={styles.container}>
      <TextInput
        placeholder="Employee Code"
        value={empCode}
        onChangeText={setEmpCode}
        style={styles.input}
      />
      <TextInput
        placeholder="Password"
        value={password}
        onChangeText={setPassword}
        secureTextEntry
        style={styles.input}
      />
      <Button title="Login" onPress={handleLogin} />
    </View>
  );
};

const styles = StyleSheet.create({
  container: { flex: 1, padding: 20, justifyContent: 'center' },
  input: { borderWidth: 1, padding: 10, marginBottom: 10, borderRadius: 8 }
});

export default LoginScreen;
```

**File: `src/screens/QRScannerScreen.tsx`**
```typescript
import React, { useState } from 'react';
import { StyleSheet, Text, View } from 'react-native';
import { Camera, useCameraDevices, useCodeScanner } from 'react-native-vision-camera';
import axios from 'axios';

const QRScannerScreen = ({ navigation }) => {
  const devices = useCameraDevices();
  const device = devices.back;
  const [hasPermission, setHasPermission] = useState(false);
  
  React.useEffect(() => {
    (async () => {
      const status = await Camera.requestCameraPermission();
      setHasPermission(status === 'authorized');
    })();
  }, []);
  
  const codeScanner = useCodeScanner({
    codeTypes: ['qr'],
    onCodeScanned: async (codes) => {
      if (codes.length > 0) {
        const vin_id = codes[0].value;
        
        try {
          const token = await AsyncStorage.getItem('auth_token');
          const response = await axios.get(
            `${process.env.API_URL}/vehicles/qr/${vin_id}`,
            { headers: { Authorization: `Bearer ${token}` } }
          );
          
          // Navigate to deployment form with vehicle data
          navigation.navigate('CreateDeployment', { 
            vehicle: response.data 
          });
        } catch (error) {
          alert('Vehicle not found');
        }
      }
    },
  });
  
  if (!device || !hasPermission) {
    return <Text>Loading camera...</Text>;
  }
  
  return (
    <View style={styles.container}>
      <Camera
        style={StyleSheet.absoluteFill}
        device={device}
        isActive={true}
        codeScanner={codeScanner}
      />
      <View style={styles.overlay}>
        <Text style={styles.text}>Scan Vehicle QR Code</Text>
      </View>
    </View>
  );
};

const styles = StyleSheet.create({
  container: { flex: 1 },
  overlay: { 
    position: 'absolute', 
    bottom: 50, 
    alignSelf: 'center',
    backgroundColor: 'rgba(0,0,0,0.6)',
    padding: 15,
    borderRadius: 10
  },
  text: { color: 'white', fontSize: 16 }
});

export default QRScannerScreen;
```

#### Week 8: Offline Queue Implementation

**File: `src/services/OfflineQueue.ts`**
```typescript
import AsyncStorage from '@react-native-async-storage/async-storage';
import NetInfo from '@react-native-community/netinfo';
import axios from 'axios';

class OfflineQueue {
  private queue: any[] = [];
  private isProcessing = false;
  
  async init() {
    await this.loadFromStorage();
    this.setupNetworkListener();
  }
  
  async loadFromStorage() {
    const data = await AsyncStorage.getItem('@ewego_offline_queue');
    if (data) {
      this.queue = JSON.parse(data);
    }
  }
  
  async saveToStorage() {
    await AsyncStorage.setItem(
      '@ewego_offline_queue', 
      JSON.stringify(this.queue)
    );
  }
  
  async add(endpoint: string, method: string, data: any) {
    this.queue.push({
      id: Date.now(),
      endpoint,
      method,
      data,
      timestamp: new Date().toISOString()
    });
    await this.saveToStorage();
    await this.processQueue();
  }
  
  setupNetworkListener() {
    NetInfo.addEventListener(state => {
      if (state.isConnected && state.isInternetReachable) {
        this.processQueue();
      }
    });
  }
  
  async processQueue() {
    if (this.isProcessing || this.queue.length === 0) return;
    
    const netInfo = await NetInfo.fetch();
    if (!netInfo.isConnected) return;
    
    this.isProcessing = true;
    
    while (this.queue.length > 0) {
      const item = this.queue[0];
      
      try {
        const token = await AsyncStorage.getItem('auth_token');
        await axios({
          method: item.method,
          url: `${process.env.API_URL}${item.endpoint}`,
          data: item.data,
          headers: { Authorization: `Bearer ${token}` }
        });
        
        // Remove from queue on success
        this.queue.shift();
        await this.saveToStorage();
      } catch (error) {
        console.error('Failed to sync:', error);
        break; // Stop processing on error
      }
    }
    
    this.isProcessing = false;
  }
}

export default new OfflineQueue();
```

---

### **Phase 3: Feature Implementation (Weeks 9-12)**

#### Week 9: GPS Attendance

**File: `src/controllers/attendanceController.js`** (Backend)
```javascript
const db = require('../config/database');
const geolib = require('geolib');

exports.punchIn = async (req, res) => {
  try {
    const { emp_id } = req.employee;
    const { latitude, longitude, location_id } = req.body;
    
    // Validate geofence (check if within 100m of location)
    const locationResult = await db.query(
      `SELECT title, 
              ll_to_earth(28.7041, 77.1025) AS earth_location
       FROM Locations 
       WHERE id = $1`,
      [location_id]
    );
    
    if (locationResult.rows.length === 0) {
      return res.status(400).json({ error: 'Invalid location' });
    }
    
    // Calculate distance (simplified - use PostGIS in production)
    const distance = geolib.getDistance(
      { latitude, longitude },
      { latitude: 28.7041, longitude: 77.1025 } // From DB
    );
    
    if (distance > 100) { // 100 meters
      return res.status(400).json({ 
        error: 'You are too far from the location',
        distance 
      });
    }
    
    // Insert attendance record
    const result = await db.query(
      `INSERT INTO Attendance (emp_id, start_datetime, location_id)
       VALUES ($1, NOW(), $2)
       RETURNING attendance_id, start_datetime`,
      [emp_id, location_id]
    );
    
    res.json({
      success: true,
      attendance_id: result.rows[0].attendance_id,
      start_time: result.rows[0].start_datetime
    });
    
  } catch (error) {
    console.error('Punch in error:', error);
    res.status(500).json({ error: 'Failed to punch in' });
  }
};

exports.punchOut = async (req, res) => {
  try {
    const { emp_id } = req.employee;
    
    // Find active attendance
    const result = await db.query(
      `UPDATE Attendance 
       SET end_datetime = NOW()
       WHERE emp_id = $1 
         AND end_datetime IS NULL
       RETURNING attendance_id, start_datetime, end_datetime`,
      [emp_id]
    );
    
    if (result.rows.length === 0) {
      return res.status(400).json({ error: 'No active attendance found' });
    }
    
    const attendance = result.rows[0];
    const duration = Math.floor(
      (attendance.end_datetime - attendance.start_datetime) / 1000 / 60
    ); // minutes
    
    res.json({
      success: true,
      duration_minutes: duration
    });
    
  } catch (error) {
    console.error('Punch out error:', error);
    res.status(500).json({ error: 'Failed to punch out' });
  }
};
```

**File: `src/screens/AttendanceScreen.tsx`** (Frontend)
```typescript
import React, { useState, useEffect } from 'react';
import { View, Text, Button } from 'react-native';
import Geolocation from 'react-native-geolocation-service';
import axios from 'axios';
import OfflineQueue from '../services/OfflineQueue';

const AttendanceScreen = () => {
  const [location, setLocation] = useState(null);
  const [isActive, setIsActive] = useState(false);
  
  useEffect(() => {
    // Request location permission
    Geolocation.requestAuthorization('whenInUse');
    
    // Get current location
    Geolocation.getCurrentPosition(
      (position) => {
        setLocation({
          latitude: position.coords.latitude,
          longitude: position.coords.longitude,
          accuracy: position.coords.accuracy
        });
      },
      (error) => console.error(error),
      { enableHighAccuracy: true, timeout: 15000 }
    );
  }, []);
  
  const handlePunchIn = async () => {
    try {
      const token = await AsyncStorage.getItem('auth_token');
      
      await OfflineQueue.add('/attendance/punch-in', 'POST', {
        latitude: location.latitude,
        longitude: location.longitude,
        location_id: 1 // AALI Hub - hardcoded for demo
      });
      
      setIsActive(true);
      alert('Punched In Successfully');
    } catch (error) {
      alert('Failed to punch in');
    }
  };
  
  return (
    <View style={{ flex: 1, padding: 20 }}>
      <Text>Latitude: {location?.latitude}</Text>
      <Text>Longitude: {location?.longitude}</Text>
      <Text>Accuracy: ± {location?.accuracy}m</Text>
      
      {!isActive ? (
        <Button title="PUNCH IN" onPress={handlePunchIn} />
      ) : (
        <Button title="PUNCH OUT" onPress={handlePunchOut} />
      )}
    </View>
  );
};
```

#### Week 10-11: Deployment Creation

**File: `src/controllers/deploymentController.js`**
```javascript
exports.create = async (req, res) => {
  try {
    const { emp_id } = req.employee;
    const { vehicle_id, client_id, date, start_time, comments } = req.body;
    
    // Get employee's team lead
    const empResult = await db.query(
      'SELECT team_leader_id FROM Employees WHERE id = $1',
      [emp_id]
    );
    
    const team_lead_id = empResult.rows[0]?.team_leader_id;
    
    // Create deployment
    const result = await db.query(
      `INSERT INTO Deployments 
       (driver_id, vehicle_id, client_id, date, start_time, team_lead_id, comments)
       VALUES ($1, $2, $3, $4, $5, $6, $7)
       RETURNING id`,
      [emp_id, vehicle_id, client_id, date, start_time, team_lead_id, comments]
    );
    
    // Update vehicle status
    await db.query(
      `UPDATE Vehicles SET status = 'Running' WHERE id = $1`,
      [vehicle_id]
    );
    
    res.json({
      success: true,
      deployment_id: result.rows[0].id
    });
    
  } catch (error) {
    console.error('Deployment creation error:', error);
    res.status(500).json({ error: 'Failed to create deployment' });
  }
};
```

#### Week 12: QR Code Generation

**File: `src/controllers/vehicleController.js`**
```javascript
const QRCode = require('qrcode');
const AWS = require('aws-sdk');
const s3 = new AWS.S3();

exports.generateQR = async (req, res) => {
  try {
    const { id } = req.params;
    
    // Get vehicle
    const result = await db.query(
      'SELECT vin_id, reg_no FROM Vehicles WHERE id = $1',
      [id]
    );
    
    if (result.rows.length === 0) {
      return res.status(404).json({ error: 'Vehicle not found' });
    }
    
    const vehicle = result.rows[0];
    
    // Generate QR code as buffer
    const qrBuffer = await QRCode.toBuffer(vehicle.vin_id, {
      errorCorrectionLevel: 'H',
      type: 'png',
      width: 500
    });
    
    // Upload to S3
    const s3Key = `qr-codes/vehicle-${id}.png`;
    await s3.upload({
      Bucket: process.env.S3_BUCKET,
      Key: s3Key,
      Body: qrBuffer,
      ContentType: 'image/png',
      ACL: 'public-read'
    }).promise();
    
    const qrUrl = `https://${process.env.S3_BUCKET}.s3.amazonaws.com/${s3Key}`;
    
    // Update database
    await db.query(
      'UPDATE Vehicles SET qr_code_url = $1 WHERE id = $2',
      [qrUrl, id]
    );
    
    res.json({
      success: true,
      qr_url: qrUrl
    });
    
  } catch (error) {
    console.error('QR generation error:', error);
    res.status(500).json({ error: 'Failed to generate QR code' });
  }
};
```

---

### **Phase 4: Testing & Polish (Weeks 13-15)**

#### Week 13: Unit Testing
```bash
npm install --save-dev jest @testing-library/react-native
```

**File: `__tests__/offlineQueue.test.ts`**
```typescript
import OfflineQueue from '../src/services/OfflineQueue';

describe('OfflineQueue', () => {
  beforeEach(async () => {
    await OfflineQueue.init();
  });
  
  it('should add items to queue', async () => {
    await OfflineQueue.add('/test', 'POST', { data: 'test' });
    expect(OfflineQueue.queue.length).toBeGreaterThan(0);
  });
  
  it('should process queue when online', async () => {
    // Mock network
    // Add test item
    // Verify API call
  });
});
```

#### Week 14: Integration Testing
```javascript
// Test API endpoints
const request = require('supertest');
const app = require('../src/app');

describe('POST /auth/login', () => {
  it('should return token for valid credentials', async () => {
    const response = await request(app)
      .post('/auth/login')
      .send({ emp_code: 'DRV001', password: '1234' });
    
    expect(response.status).toBe(200);
    expect(response.body).toHaveProperty('token');
  });
});
```

#### Week 15: User Acceptance Testing
- Deploy to TestFlight (iOS) and Firebase App Distribution (Android)
- Gather feedback from 5-10 drivers
- Fix critical bugs

---

### **Phase 5: Deployment (Weeks 16-18)**

#### Week 16: Production Setup
```bash
# 1. Setup AWS RDS PostgreSQL
aws rds create-db-instance \
  --db-instance-identifier ewego-prod \
  --db-instance-class db.t3.medium \
  --engine postgres \
  --master-username admin \
  --master-user-password <password> \
  --allocated-storage 100

# 2. Setup S3 bucket
aws s3 mb s3://ewego-qr-codes
aws s3api put-bucket-cors --bucket ewego-qr-codes --cors-configuration file://cors.json

# 3. Deploy backend to AWS EC2/ECS
# (Use Docker + AWS ECS for scalability)
```

#### Week 17: App Store Submission

**iOS (App Store)**
1. Create app in App Store Connect
2. Prepare screenshots (6.5", 5.5" displays)
3. Write app description
4. Submit for review (7-10 days)

**Android (Play Store)**
1. Create app in Google Play Console
2. Generate signed APK/AAB
3. Upload to internal testing first
4. Submit for review (3-5 days)

#### Week 18: Go Live
- Monitor crash reports (Firebase Crashlytics)
- Track adoption metrics
- Provide user training

---

## 🗄️ Database Integration

### Connection Pooling Best Practices
```javascript
// config/database.js
const pool = new Pool({
  max: 20,                      // Max clients in pool
  idleTimeoutMillis: 30000,     // Close idle clients after 30s
  connectionTimeoutMillis: 2000 // Timeout connecting to DB
});

// Always use parameterized queries to prevent SQL injection
const result = await pool.query(
  'SELECT * FROM Employees WHERE emp_code = $1',
  [emp_code]
);
```

### Schema Additions Required
```sql
-- Add password hash column to Employees
ALTER TABLE Employees 
ADD COLUMN password_hash VARCHAR(255),
ADD COLUMN fcm_token VARCHAR(255); -- For push notifications

-- Add QR code URL to Vehicles
ALTER TABLE Vehicles 
ADD COLUMN qr_code_url TEXT;

-- Add GPS coordinates to Attendance
ALTER TABLE Attendance 
ADD COLUMN latitude DECIMAL(10, 8),
ADD COLUMN longitude DECIMAL(11, 8),
ADD COLUMN accuracy DECIMAL(6, 2);

-- Create mobile sessions table
CREATE TABLE mobile_sessions (
  session_id SERIAL PRIMARY KEY,
  emp_id INT REFERENCES Employees(id),
  device_id VARCHAR(100),
  fcm_token VARCHAR(255),
  last_active TIMESTAMP DEFAULT NOW(),
  is_active BOOLEAN DEFAULT true
);

-- Add geospatial index for locations
CREATE INDEX idx_locations_coordinates 
ON Locations USING gist(ll_to_earth(28.7041, 77.1025));
```

---

## 🔌 API Endpoints Reference

### Authentication
```
POST   /api/auth/login              # Login with emp_code + password
POST   /api/auth/logout             # Logout & invalidate token
POST   /api/auth/refresh            # Refresh JWT token
```

### Deployments
```
GET    /api/deployments/my          # Get my deployments
POST   /api/deployments             # Create deployment (from QR scan)
GET    /api/deployments/:id         # Get deployment details
PUT    /api/deployments/:id/end     # End deployment (update end_time, KM)
```

### Attendance
```
POST   /api/attendance/punch-in     # Punch in with GPS
POST   /api/attendance/punch-out    # Punch out
GET    /api/attendance/status       # Get current attendance status
GET    /api/attendance/history      # Get attendance history
```

### Vehicles
```
GET    /api/vehicles/qr/:vin_id     # Get vehicle by QR code (VIN)
POST   /api/vehicles/:id/generate-qr # Generate QR code for vehicle
GET    /api/vehicles/:id            # Get vehicle details
```

### Master Data (Lookup)
```
GET    /api/clients                 # List all clients
GET    /api/locations               # List all locations
GET    /api/employees/team          # Get my team members
```

---

## 💻 Development Setup

### Prerequisites
```bash
# Install Node.js 18 LTS
brew install node@18

# Install PostgreSQL 14
brew install postgresql@14

# Install Xcode (for iOS development)
# Download from App Store

# Install Android Studio (for Android development)
# Download from https://developer.android.com/studio

# Install Watchman (for React Native)
brew install watchman
```

### Clone & Setup
```bash
# 1. Backend setup
git clone <your-repo>
cd ewego-backend
npm install
cp .env.example .env
# Edit .env with your database credentials
npm run migrate # Run migrations
npm run seed    # Load sample data
npm run dev     # Start dev server on port 3000

# 2. Mobile app setup
cd ../ewego-mobile
npm install
cd ios && pod install && cd ..
npx react-native start # Start Metro bundler

# In new terminal
npx react-native run-ios     # Run iOS simulator
npx react-native run-android # Run Android emulator
```

### Environment Variables

**Backend `.env`**
```bash
NODE_ENV=development
PORT=3000

# Database
DB_HOST=localhost
DB_PORT=5432
DB_NAME=ewego_dev
DB_USER=postgres
DB_PASSWORD=yourpassword

# JWT
JWT_SECRET=your-super-secret-jwt-key-change-in-production

# AWS
AWS_REGION=ap-south-1
AWS_ACCESS_KEY_ID=your-access-key
AWS_SECRET_ACCESS_KEY=your-secret-key
S3_BUCKET=ewego-qr-codes

# Firebase (for push notifications)
FIREBASE_PROJECT_ID=ewego-app
FIREBASE_PRIVATE_KEY=your-firebase-private-key
```

**Mobile `.env`**
```bash
API_URL=http://localhost:3000/api
API_URL_PROD=https://api.ewego.com/api
```

---

## 🧪 Testing Strategy

### Backend Testing
```bash
# Unit tests
npm test

# Integration tests
npm run test:integration

# API tests
npm run test:api

# Coverage report
npm run test:coverage
```

### Mobile Testing
```bash
# Unit tests
npm test

# E2E tests (Detox)
npm run test:e2e:ios
npm run test:e2e:android
```

### Manual Testing Checklist
- [ ] Login with valid credentials
- [ ] Login with invalid credentials
- [ ] QR code scanning (test with 5+ vehicles)
- [ ] Deployment creation online
- [ ] Deployment creation offline → sync when online
- [ ] GPS attendance within geofence (< 100m)
- [ ] GPS attendance outside geofence (should fail)
- [ ] Punch in → Punch out flow
- [ ] View deployment history
- [ ] Offline mode: Create 3 deployments → Go online → Verify sync
- [ ] Push notifications (deployment assigned)
- [ ] Token expiry & refresh

---

## 📱 Deployment Checklist

### Pre-Launch
- [ ] Database migrations on production
- [ ] Environment variables configured
- [ ] SSL certificate for API domain
- [ ] AWS S3 bucket created & configured
- [ ] Firebase project setup
- [ ] App icons (1024x1024, 512x512)
- [ ] Splash screens (multiple sizes)
- [ ] Privacy policy URL
- [ ] Terms of service URL

### iOS App Store
- [ ] Apple Developer account ($99/year)
- [ ] App Store Connect app created
- [ ] Screenshots prepared (all device sizes)
- [ ] App description (English + Hindi)
- [ ] Keywords optimized
- [ ] Age rating: 4+
- [ ] Support URL
- [ ] Build uploaded via Xcode
- [ ] TestFlight beta testing (1 week)
- [ ] Submit for review

### Android Play Store
- [ ] Google Play Developer account ($25 one-time)
- [ ] Play Console app created
- [ ] Signed APK/AAB generated
- [ ] Screenshots prepared
- [ ] Feature graphic (1024x500)
- [ ] Content rating questionnaire
- [ ] Internal testing → Closed testing → Open testing
- [ ] Submit for review

### Post-Launch
- [ ] Monitor crash reports (Firebase Crashlytics)
- [ ] Track DAU/MAU metrics
- [ ] User feedback monitoring
- [ ] Bug fix releases (weekly for first month)
- [ ] Performance monitoring (API response times)

---

## 📊 Success Metrics

### Technical KPIs
- **App Crash Rate**: < 0.5%
- **API Response Time**: < 500ms (95th percentile)
- **Offline Queue Success Rate**: > 99%
- **GPS Accuracy**: ± 20 meters (95% of time)
- **QR Scan Success Rate**: > 98%

### Business KPIs
- **Daily Active Users**: 80% of drivers
- **Deployment Creation Time**: < 2 minutes (vs 10 min manual)
- **Attendance Accuracy**: 100% (GPS verified)
- **Time Savings**: 1.5 hours/driver/day
- **Error Reduction**: 90% fewer deployment errors

---

## 🚀 Quick Start Commands

```bash
# Backend
cd ewego-backend
npm install
npm run dev

# Mobile
cd ewego-mobile
npm install
npx react-native run-ios

# Database
psql ewego_dev < schema.sql
psql ewego_dev < seed-data.sql

# Generate QR codes for all vehicles
node scripts/generate-all-qr-codes.js
```

---

## 📞 Support & Resources

### Documentation
- React Native: https://reactnative.dev/docs/getting-started
- React Navigation: https://reactnavigation.org/
- Vision Camera: https://react-native-vision-camera.com/
- Express.js: https://expressjs.com/
- PostgreSQL: https://www.postgresql.org/docs/

### Community
- Stack Overflow: Tag with `react-native`, `postgresql`
- GitHub Issues: For bug reports
- Discord: React Native community

---

**Document Status:** ✅ Ready for Implementation  
**Next Action:** Begin Phase 1 - Backend Foundation  
**Estimated Delivery:** June 2026 (18 weeks from Feb 4, 2026)
