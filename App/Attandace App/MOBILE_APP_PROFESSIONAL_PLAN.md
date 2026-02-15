# EV Logistics Mobile App - Professional Implementation Plan

## Executive Summary

A mobile application for real-time deployment management and attendance tracking, enabling QR code-based vehicle assignment and GPS-enabled punch-in/out functionality for drivers and team leads in the EV logistics ecosystem.

---

## 1. Application Overview

### 1.1 Core Objectives
- **Streamline Deployment Creation**: Replace verbal assignments with QR code scanning for instant deployment creation
- **Automated Attendance Tracking**: GPS-enabled punch-in/out with location verification
- **Real-Time Data Synchronization**: Seamless integration with PostgreSQL backend
- **Offline-First Design**: Critical operations work without internet connectivity

### 1.2 Target Users
1. **Drivers**: Scan vehicle QR codes, punch attendance, view assignments
2. **Team Leads**: Assign vehicles, monitor team attendance, approve deployments
3. **Managers**: Overview dashboards, reports, deployment analytics

---

## 2. Technology Stack Recommendation

### 2.1 Mobile Framework Options

#### **Option 1: React Native (Recommended)**
✅ **Pros:**
- Single codebase for iOS and Android
- Large community and ecosystem
- Fast development cycle
- React web app can share components
- Excellent QR code libraries (`react-native-vision-camera`, `react-native-camera-kit`)
- Strong GPS/location support

**Stack:**
- **Frontend**: React Native 0.73+
- **Navigation**: React Navigation 6.x
- **State Management**: Redux Toolkit / Zustand
- **Local Database**: WatermelonDB / SQLite
- **QR Scanner**: react-native-vision-camera (recommended) / react-native-camera-kit
- **Location**: react-native-geolocation-service
- **Offline Sync**: Redux Persist + @react-native-async-storage/async-storage + Custom Sync Engine
- **Network Detection**: @react-native-community/netinfo

#### **Option 2: Flutter**
✅ **Pros:**
- High performance native compilation
- Beautiful UI components out of box
- Growing ecosystem
- Good QR and GPS libraries

**Stack:**
- **Framework**: Flutter 3.x
- **State Management**: Riverpod / Bloc
- **Local Storage**: Sqflite / Hive
- **QR Scanner**: qr_code_scanner / mobile_scanner
- **Location**: geolocator package

#### **Option 3: Native (iOS Swift + Android Kotlin)**
✅ **Pros:**
- Best performance
- Full platform control
- Advanced native features

❌ **Cons:**
- Requires 2 separate codebases
- Higher development cost and time

### 2.2 Backend Architecture

```
Mobile App → REST API / GraphQL → Node.js/Express → PostgreSQL
                                 ↓
                        Redis Cache (Session/Real-time)
                                 ↓
                        WebSocket (Live Updates)
```

**Technology Stack:**
- **Runtime**: Node.js 18 LTS or 20 LTS
- **API Layer**: Node.js + Express.js / NestJS
- **Database**: PostgreSQL 14+ (15+ recommended)
- **Cache**: Redis 6+
- **Authentication**: JWT + Refresh Tokens
- **File Storage**: AWS S3 / CloudFlare R2 (QR codes, images)
- **Push Notifications**: Firebase Cloud Messaging (FCM)
- **Analytics**: Mixpanel / Firebase Analytics

**Key npm Packages:**
- `pg` - PostgreSQL client for Node.js
- `express` - Web framework
- `jsonwebtoken` - JWT authentication
- `bcrypt` - Password hashing
- `ioredis` - Redis client
- `geolib` - Geolocation distance calculations
- `qrcode` - QR code generation
- `multer` / `multer-s3` - File upload handling
- `firebase-admin` - Push notifications

### 2.3 Infrastructure

**Option 1: Cloud-Native (Recommended for Scalability)**
- **Hosting**: AWS EC2 / DigitalOcean / Render
- **Database**: AWS RDS PostgreSQL / Supabase
- **CDN**: CloudFlare
- **Monitoring**: Sentry (error tracking), DataDog (performance)

**Option 2: Self-Hosted (Cost-Effective)**
- **Server**: VPS (Hetzner, Contabo)
- **Database**: Self-managed PostgreSQL
- **Backup**: Automated daily backups to S3

---

## 3. Core Features Specification

### 3.1 QR Code-Based Deployment Creation

#### **Feature Flow:**

```
1. Team Lead verbally assigns: "Driver X, take Vehicle Y to Client Z"
   ↓
2. Driver opens app → Taps "Scan Vehicle QR Code"
   ↓
3. Camera opens → Scans QR code on vehicle dashboard
   ↓
4. QR Code contains: {"vehicle_id": 5, "reg_no": "MH-01-AB-1234", "vin_id": "VIN123"}
   ↓
5. App validates vehicle_id exists and status = 'Idle'
   ↓
6. App shows pre-filled form:
   - Vehicle: MH-01-AB-1234 (auto-filled, locked)
   - Driver: Current user (auto-filled, locked)
   - Client: [Team Lead selects or Driver confirms]
   - Team Lead: [Auto-detected from driver's team_leader_id]
   - Date/Time: Current timestamp (editable)
   ↓
7. Driver taps "Start Deployment"
   ↓
8. API creates Deployment record:
   INSERT INTO Deployments (driver_id, vehicle_id, client_id, team_lead_id, 
                           date, start_time, deployment_type)
   VALUES (driver_id, scanned_vehicle_id, client_id, team_lead_id, 
          CURRENT_DATE, CURRENT_TIMESTAMP, 'Regular');
   ↓
9. Vehicle status updated: UPDATE Vehicles SET status='Running' WHERE id=vehicle_id
   ↓
10. Success confirmation with deployment ID shown to driver
```

#### **Technical Implementation:**

**QR Code Generation (One-time Setup):**
```javascript
// Backend script to generate QR codes for all vehicles
const QRCode = require('qrcode');

async function generateVehicleQRCodes() {
  const vehicles = await db.query('SELECT id, reg_no, vin_id FROM Vehicles');
  
  for (const vehicle of vehicles) {
    const qrData = {
      type: 'vehicle',
      vehicle_id: vehicle.id,
      reg_no: vehicle.reg_no,
      vin_id: vehicle.vin_id,
      generated_at: new Date().toISOString()
    };
    
    const qrCodeImage = await QRCode.toDataURL(JSON.stringify(qrData));
    // Save to S3 or print as physical stickers for vehicles
    await saveQRCode(vehicle.id, qrCodeImage);
  }
}

// Helper function implementation
async function saveQRCode(vehicleId, qrCodeImage) {
  const fs = require('fs');
  const path = require('path');
  const AWS = require('aws-sdk');
  
  // Remove data URL prefix
  const base64Data = qrCodeImage.replace(/^data:image\/png;base64,/, '');
  const buffer = Buffer.from(base64Data, 'base64');
  
  // Option 1: Save to local file system (for printing)
  const localPath = path.join(__dirname, '../public/qr-codes', `vehicle-${vehicleId}.png`);
  fs.mkdirSync(path.dirname(localPath), { recursive: true });
  fs.writeFileSync(localPath, buffer);
  
  // Option 2: Upload to S3 (for app access)
  const s3 = new AWS.S3();
  const s3Key = `qr-codes/vehicle-${vehicleId}.png`;
  await s3.upload({
    Bucket: process.env.S3_BUCKET,
    Key: s3Key,
    Body: buffer,
    ContentType: 'image/png',
    ACL: 'public-read'
  }).promise();
  
  // Update vehicle record with QR code URL
  await db.query(
    'UPDATE Vehicles SET qr_code_url = $1, qr_code_generated_at = CURRENT_TIMESTAMP WHERE id = $2',
    [`https://${process.env.S3_BUCKET}.s3.amazonaws.com/${s3Key}`, vehicleId]
  );
  
  return s3Key;
}
```

**Mobile App - QR Scanner Component:**
```javascript
// React Native Example using Vision Camera
import { Camera, useCameraDevice, useCodeScanner } from 'react-native-vision-camera';

const QRScanner = () => {
  const device = useCameraDevice('back');
  
  const codeScanner = useCodeScanner({
    codeTypes: ['qr'],
    onCodeScanned: async (codes) => {
      if (codes.length === 0) return;
      
      try {
        const vehicleData = JSON.parse(codes[0].value);
      
      if (vehicleData.type !== 'vehicle') {
        alert('Invalid QR Code. Please scan a vehicle QR code.');
        return;
      }
      
      // Fetch vehicle details and validate
      const response = await api.post('/deployments/scan-vehicle', {
        vehicle_id: vehicleData.vehicle_id,
        driver_id: currentUser.id
      });
      
      if (response.data.success) {
        navigation.navigate('CreateDeployment', {
          vehicleData: response.data.vehicle,
          preFilledData: response.data.preFilledData
        });
      }
    } catch (error) {
        alert('Error scanning QR code: ' + error.message);
      }
    }
  });
  
  if (!device) return <Text>Loading camera...</Text>;
  
  return (
    <Camera
      style={StyleSheet.absoluteFill}
      device={device}
      isActive={true}
      codeScanner={codeScanner}
    />
  );
};
```

**Backend API Endpoint:**
```javascript
// POST /api/v1/deployments/scan-vehicle
app.post('/deployments/scan-vehicle', authenticateDriver, async (req, res) => {
  const { vehicle_id, driver_id } = req.body;
  
  // 1. Validate vehicle exists and is available
  const vehicle = await db.query(
    `SELECT v.*, e.name as handler_name 
     FROM Vehicles v 
     LEFT JOIN Employees e ON v.handler_emp_id = e.id 
     WHERE v.id = $1`,
    [vehicle_id]
  );
  
  if (!vehicle.rows[0]) {
    return res.status(404).json({ error: 'Vehicle not found' });
  }
  
  if (vehicle.rows[0].status !== 'Idle') {
    return res.status(400).json({ 
      error: `Vehicle is currently ${vehicle.rows[0].status}. Cannot create deployment.` 
    });
  }
  
  // 2. Get driver's team lead
  const driver = await db.query(
    'SELECT team_leader_id FROM Employees WHERE id = $1',
    [driver_id]
  );
  
  // 3. Return pre-filled data
  res.json({
    success: true,
    vehicle: vehicle.rows[0],
    preFilledData: {
      driver_id: driver_id,
      vehicle_id: vehicle_id,
      team_lead_id: driver.rows[0].team_leader_id,
      date: new Date().toISOString().split('T')[0],
      start_time: new Date().toISOString()
    }
  });
});

// POST /api/v1/deployments/create
app.post('/deployments/create', authenticateDriver, async (req, res) => {
  const { driver_id, vehicle_id, client_id, team_lead_id, comments } = req.body;
  
  const client = await db.getClient();
  
  try {
    await client.query('BEGIN');
    
    // Create deployment
    const deployment = await client.query(
      `INSERT INTO Deployments 
       (driver_id, vehicle_id, client_id, team_lead_id, date, start_time, deployment_type, comments)
       VALUES ($1, $2, $3, $4, CURRENT_DATE, CURRENT_TIMESTAMP, 'Regular', $5)
       RETURNING *`,
      [driver_id, vehicle_id, client_id, team_lead_id, comments]
    );
    
    // Update vehicle status
    await client.query(
      "UPDATE Vehicles SET status = 'Running' WHERE id = $1",
      [vehicle_id]
    );
    
    await client.query('COMMIT');
    
    // Send push notification to team lead
    await sendPushNotification(team_lead_id, {
      title: 'New Deployment Started',
      body: `Driver started deployment with vehicle ${vehicle_id}`
    });
    
    res.json({ success: true, deployment: deployment.rows[0] });
  } catch (error) {
    await client.query('ROLLBACK');
    res.status(500).json({ error: error.message });
  } finally {
    client.release();
  }
});

// Helper function: Send push notification
async function sendPushNotification(userId, payload) {
  const admin = require('firebase-admin');
  
  // Get user's FCM token from mobile_sessions
  const userSession = await db.query(
    'SELECT fcm_token FROM mobile_sessions WHERE emp_id = $1 AND is_active = true ORDER BY last_active_at DESC LIMIT 1',
    [userId]
  );
  
  if (userSession.rows[0]?.fcm_token) {
    try {
      await admin.messaging().send({
        token: userSession.rows[0].fcm_token,
        notification: {
          title: payload.title,
          body: payload.body
        },
        data: payload.data || {}
      });
    } catch (error) {
      console.error('Failed to send push notification:', error);
    }
  }
}
```

---

### 3.2 GPS-Enabled Attendance Tracking

#### **Feature Flow:**

```
1. Driver arrives at work location (Parking, OriginHub, DestinationHub)
   ↓
2. Opens app → Taps "Punch In" button
   ↓
3. App requests GPS permission → Gets current coordinates
   ↓
4. App sends:
   - emp_id: Current user ID
   - timestamp: Current datetime
   - latitude: 28.7041° N
   - longitude: 77.1025° E
   - accuracy: 15 meters
   ↓
5. Backend validates location against registered Locations table
   ↓
6. If within 100m radius of registered location:
   - Creates Attendance record with location_id
   - Returns success with location name
   ↓
7. If outside registered locations:
   - Still creates attendance with NULL location_id
   - Stores GPS coordinates in separate column
   - Flags for manager review
   ↓
8. At end of shift: Driver taps "Punch Out"
   ↓
9. Updates end_datetime for the attendance record
   ↓
10. Calculates total work hours and displays to driver
```

#### **Enhanced Schema Modification:**

```sql
-- Add GPS columns to Attendance table
ALTER TABLE Attendance 
ADD COLUMN punch_in_latitude DECIMAL(10, 8),
ADD COLUMN punch_in_longitude DECIMAL(11, 8),
ADD COLUMN punch_out_latitude DECIMAL(10, 8),
ADD COLUMN punch_out_longitude DECIMAL(11, 8),
ADD COLUMN punch_in_accuracy DECIMAL(6, 2),
ADD COLUMN punch_out_accuracy DECIMAL(6, 2),
ADD COLUMN is_location_verified BOOLEAN DEFAULT false,
ADD COLUMN device_info JSONB; -- Store device details for audit

-- Add index for location-based queries
-- Note: Requires PostgreSQL earthdistance extension
CREATE EXTENSION IF NOT EXISTS cube;
CREATE EXTENSION IF NOT EXISTS earthdistance;

CREATE INDEX idx_attendance_gps ON Attendance 
USING gist (ll_to_earth(punch_in_latitude, punch_in_longitude));

-- Alternative: Simple B-tree indexes (if extensions not available)
-- CREATE INDEX idx_attendance_lat ON Attendance(punch_in_latitude);
-- CREATE INDEX idx_attendance_lng ON Attendance(punch_in_longitude);

-- Add geofence radius to Locations table
ALTER TABLE Locations
ADD COLUMN latitude DECIMAL(10, 8),
ADD COLUMN longitude DECIMAL(11, 8),
ADD COLUMN geofence_radius_meters INT DEFAULT 100;
```

#### **Technical Implementation:**

**Mobile App - Attendance Component:**
```javascript
// React Native Example
import Geolocation from 'react-native-geolocation-service';
import { request, PERMISSIONS, RESULTS } from 'react-native-permissions';

const AttendanceScreen = () => {
  const [attendanceStatus, setAttendanceStatus] = useState(null);
  const [currentLocation, setCurrentLocation] = useState(null);
  
  useEffect(() => {
    checkAttendanceStatus();
    requestLocationPermission();
  }, []);
  
  const requestLocationPermission = async () => {
    const permission = Platform.OS === 'ios' 
      ? PERMISSIONS.IOS.LOCATION_WHEN_IN_USE 
      : PERMISSIONS.ANDROID.ACCESS_FINE_LOCATION;
    
    const result = await request(permission);
    if (result === RESULTS.GRANTED) {
      getCurrentLocation();
    }
  };
  
  const getCurrentLocation = () => {
    Geolocation.getCurrentPosition(
      (position) => {
        setCurrentLocation({
          latitude: position.coords.latitude,
          longitude: position.coords.longitude,
          accuracy: position.coords.accuracy,
          timestamp: position.timestamp
        });
      },
      (error) => {
        Alert.alert('Location Error', error.message);
      },
      { 
        enableHighAccuracy: true, 
        timeout: 15000, 
        maximumAge: 10000 
      }
    );
  };
  
  const handlePunchIn = async () => {
    if (!currentLocation) {
      Alert.alert('Error', 'Unable to get your location. Please enable GPS.');
      return;
    }
    
    try {
      const response = await api.post('/attendance/punch-in', {
        emp_id: currentUser.id,
        latitude: currentLocation.latitude,
        longitude: currentLocation.longitude,
        accuracy: currentLocation.accuracy,
        device_info: {
          platform: Platform.OS,
          version: Platform.Version,
          app_version: '1.0.0'
        }
      });
      
      if (response.data.success) {
        setAttendanceStatus(response.data.attendance);
        Alert.alert(
          'Punch In Successful',
          `Location: ${response.data.location_name || 'Outside registered area'}\n` +
          `Time: ${new Date().toLocaleTimeString()}`
        );
      }
    } catch (error) {
      Alert.alert('Error', error.message);
    }
  };
  
  const handlePunchOut = async () => {
    if (!currentLocation) {
      Alert.alert('Error', 'Unable to get your location. Please enable GPS.');
      return;
    }
    
    try {
      const response = await api.post('/attendance/punch-out', {
        attendance_id: attendanceStatus.attendance_id,
        latitude: currentLocation.latitude,
        longitude: currentLocation.longitude,
        accuracy: currentLocation.accuracy
      });
      
      if (response.data.success) {
        const hours = response.data.work_hours;
        Alert.alert(
          'Punch Out Successful',
          `Total work time: ${Math.floor(hours)} hours ${Math.round((hours % 1) * 60)} minutes`
        );
        setAttendanceStatus(null);
      }
    } catch (error) {
      Alert.alert('Error', error.message);
    }
  };
  
  return (
    <View style={styles.container}>
      <View style={styles.locationCard}>
        <Text style={styles.label}>Current Location</Text>
        {currentLocation ? (
          <>
            <Text>📍 Lat: {currentLocation.latitude.toFixed(6)}</Text>
            <Text>📍 Lng: {currentLocation.longitude.toFixed(6)}</Text>
            <Text>🎯 Accuracy: ±{currentLocation.accuracy.toFixed(0)}m</Text>
          </>
        ) : (
          <Text>Getting location...</Text>
        )}
      </View>
      
      {!attendanceStatus ? (
        <TouchableOpacity 
          style={styles.punchInButton} 
          onPress={handlePunchIn}
        >
          <Text style={styles.buttonText}>🟢 PUNCH IN</Text>
        </TouchableOpacity>
      ) : (
        <>
          <View style={styles.activeAttendance}>
            <Text style={styles.activeText}>Active Attendance</Text>
            <Text>Punched In: {new Date(attendanceStatus.start_datetime).toLocaleTimeString()}</Text>
            <Text>Duration: {calculateDuration(attendanceStatus.start_datetime)}</Text>
          </View>
          
          <TouchableOpacity 
            style={styles.punchOutButton} 
            onPress={handlePunchOut}
          >
            <Text style={styles.buttonText}>🔴 PUNCH OUT</Text>
          </TouchableOpacity>
        </>
      )}
      
      <TouchableOpacity 
        style={styles.refreshButton} 
        onPress={getCurrentLocation}
      >
        <Text>🔄 Refresh Location</Text>
      </TouchableOpacity>
    </View>
  );
};
```

**Backend API - Attendance Endpoints:**
```javascript
const geolib = require('geolib');

// POST /api/v1/attendance/punch-in
app.post('/attendance/punch-in', authenticateEmployee, async (req, res) => {
  const { emp_id, latitude, longitude, accuracy, device_info } = req.body;
  
  try {
    // Check if already punched in today
    const existingAttendance = await db.query(
      `SELECT * FROM Attendance 
       WHERE emp_id = $1 
       AND DATE(start_datetime) = CURRENT_DATE 
       AND end_datetime IS NULL`,
      [emp_id]
    );
    
    if (existingAttendance.rows.length > 0) {
      return res.status(400).json({ 
        error: 'Already punched in today',
        attendance: existingAttendance.rows[0]
      });
    }
    
    // Get all registered locations
    const locations = await db.query(
      'SELECT id, title, latitude, longitude, geofence_radius_meters FROM Locations'
    );
    
    // Find nearest location within geofence
    let matchedLocation = null;
    let minDistance = Infinity;
    
    for (const loc of locations.rows) {
      if (loc.latitude && loc.longitude) {
        const distance = geolib.getDistance(
          { latitude, longitude },
          { latitude: loc.latitude, longitude: loc.longitude }
        );
        
        if (distance <= loc.geofence_radius_meters && distance < minDistance) {
          matchedLocation = loc;
          minDistance = distance;
        }
      }
    }
    
    // Create attendance record
    const attendance = await db.query(
      `INSERT INTO Attendance 
       (emp_id, start_datetime, location_id, punch_in_latitude, punch_in_longitude, 
        punch_in_accuracy, is_location_verified, device_info)
       VALUES ($1, CURRENT_TIMESTAMP, $2, $3, $4, $5, $6, $7)
       RETURNING *`,
      [
        emp_id,
        matchedLocation ? matchedLocation.id : null,
        latitude,
        longitude,
        accuracy,
        matchedLocation !== null,
        JSON.stringify(device_info)
      ]
    );
    
    // Send notification if location not verified
    if (!matchedLocation) {
      await notifyManager(emp_id, {
        title: 'Attendance Location Alert',
        body: `Employee punched in outside registered locations`
      });
    }
    
    res.json({
      success: true,
      attendance: attendance.rows[0],
      location_name: matchedLocation ? matchedLocation.title : null,
      is_verified: matchedLocation !== null,
      distance_from_nearest: minDistance
    });
    
  } catch (error) {
    res.status(500).json({ error: error.message });
  }
});

// POST /api/v1/attendance/punch-out
app.post('/attendance/punch-out', authenticateEmployee, async (req, res) => {
  const { attendance_id, latitude, longitude, accuracy } = req.body;
  
  try {
    // Update attendance with punch-out details
    const result = await db.query(
      `UPDATE Attendance 
       SET end_datetime = CURRENT_TIMESTAMP,
           punch_out_latitude = $1,
           punch_out_longitude = $2,
           punch_out_accuracy = $3
       WHERE attendance_id = $4
       RETURNING *,
       EXTRACT(EPOCH FROM (end_datetime - start_datetime))/3600 as work_hours`,
      [latitude, longitude, accuracy, attendance_id]
    );
    
    if (result.rows.length === 0) {
      return res.status(404).json({ error: 'Attendance record not found' });
    }
    
    res.json({
      success: true,
      attendance: result.rows[0],
      work_hours: parseFloat(result.rows[0].work_hours)
    });
    
  } catch (error) {
    res.status(500).json({ error: error.message });
  }
});

// GET /api/v1/attendance/my-history
app.get('/attendance/my-history', authenticateEmployee, async (req, res) => {
  const { emp_id } = req.user;
  const { start_date, end_date } = req.query;
  
  const attendance = await db.query(
    `SELECT a.*, l.title as location_name,
            EXTRACT(EPOCH FROM (a.end_datetime - a.start_datetime))/3600 as work_hours
     FROM Attendance a
     LEFT JOIN Locations l ON a.location_id = l.id
     WHERE a.emp_id = $1
     AND DATE(a.start_datetime) BETWEEN $2 AND $3
     ORDER BY a.start_datetime DESC`,
    [emp_id, start_date, end_date]
  );
  
  res.json({ attendance: attendance.rows });
});

// Helper function: Notify employee's manager
async function notifyManager(empId, payload) {
  // Get employee's manager
  const employee = await db.query(
    'SELECT manager_id FROM Employees WHERE id = $1',
    [empId]
  );
  
  if (employee.rows[0]?.manager_id) {
    await sendPushNotification(employee.rows[0].manager_id, payload);
  }
}
```

---

## 4. App Screen Structure

### 4.1 Driver Role Screens

```
┌─────────────────────────────────┐
│  1. Login Screen                │
│     - Phone number + OTP        │
│     - Biometric login option    │
└─────────────────────────────────┘
         ↓
┌─────────────────────────────────┐
│  2. Home Dashboard              │
│     - Quick Stats               │
│     - Today's Deployments       │
│     - Attendance Status         │
│     - Pending Tasks             │
│                                 │
│     [🎯 Scan Vehicle QR]        │
│     [👤 Punch In/Out]           │
│     [📋 My Deployments]         │
│     [💰 Reimbursements]         │
└─────────────────────────────────┘
         ↓
┌─────────────────────────────────┐
│  3. QR Scanner Screen           │
│     - Camera view               │
│     - Scan vehicle QR code      │
│     - Manual vehicle entry      │
└─────────────────────────────────┘
         ↓
┌─────────────────────────────────┐
│  4. Create Deployment           │
│     - Vehicle: [Auto-filled]    │
│     - Driver: [Auto-filled]     │
│     - Client: [Select]          │
│     - Team Lead: [Auto-filled]  │
│     - Comments: [Optional]      │
│                                 │
│     [Start Deployment]          │
└─────────────────────────────────┘
         ↓
┌─────────────────────────────────┐
│  5. Active Deployment Screen    │
│     - Live KM counter           │
│     - Trip timer                │
│     - Navigation to client      │
│     - Add expenses              │
│     - [Complete Deployment]     │
└─────────────────────────────────┘
         ↓
┌─────────────────────────────────┐
│  6. Attendance Screen           │
│     - Current location display  │
│     - [Punch In] / [Punch Out]  │
│     - Today's work hours        │
│     - Monthly calendar view     │
└─────────────────────────────────┘
         ↓
┌─────────────────────────────────┐
│  7. Reimbursements Screen       │
│     - Add new expense           │
│     - Upload receipt photo      │
│     - Expense history           │
│     - Pending approvals         │
└─────────────────────────────────┘
```

### 4.2 Team Lead Role Screens

```
┌─────────────────────────────────┐
│  1. Team Lead Dashboard         │
│     - Team overview             │
│     - Active deployments        │
│     - Team attendance           │
│     - Pending approvals         │
│                                 │
│     [🚗 Assign Vehicle]         │
│     [👥 Team Attendance]        │
│     [✅ Approve Tasks]          │
└─────────────────────────────────┘
         ↓
┌─────────────────────────────────┐
│  2. Vehicle Assignment          │
│     - Available vehicles list   │
│     - Available drivers list    │
│     - Quick assignment          │
│     - Bulk assignment           │
└─────────────────────────────────┘
         ↓
┌─────────────────────────────────┐
│  3. Team Attendance View        │
│     - All team members          │
│     - Punch-in/out times        │
│     - GPS location verification │
│     - Attendance anomalies      │
└─────────────────────────────────┘
         ↓
┌─────────────────────────────────┐
│  4. Deployment Monitoring       │
│     - Live deployment map       │
│     - Driver locations          │
│     - Deployment progress       │
│     - Communication channel     │
└─────────────────────────────────┘
```

### 4.3 Manager Role Screens

```
┌─────────────────────────────────┐
│  1. Manager Dashboard           │
│     - Company-wide metrics      │
│     - Fleet utilization         │
│     - Attendance overview       │
│     - Revenue analytics         │
└─────────────────────────────────┘
         ↓
┌─────────────────────────────────┐
│  2. Reports & Analytics         │
│     - Deployment reports        │
│     - Attendance reports        │
│     - Vehicle utilization       │
│     - Driver performance        │
│     - Export to Excel/PDF       │
└─────────────────────────────────┘
         ↓
┌─────────────────────────────────┐
│  3. Approvals Center            │
│     - Reimbursement approvals   │
│     - Leave requests            │
│     - Deployment modifications  │
└─────────────────────────────────┘
```

---

## 5. Implementation Phases

### **Phase 1: Foundation (4-6 weeks)**

**Prerequisites:**
- Node.js 18 LTS or 20 LTS installed
- PostgreSQL 14+ (15+ recommended)
- Redis 6+
- npm 9+ or yarn 1.22+
- Git
- For mobile: Xcode 14+ (macOS) and Android Studio

**Week 1-2: Backend Setup**
- [ ] Set up Node.js/Express server
- [ ] PostgreSQL connection and migrations
- [ ] Install required PostgreSQL extensions (cube, earthdistance)
- [ ] JWT authentication implementation
- [ ] Basic CRUD APIs for all tables
- [ ] Redis cache setup
- [ ] API documentation (Swagger/Postman)
- [ ] Database connection pooling with pg library

**Week 3-4: Mobile App Setup**
- [ ] React Native project initialization
- [ ] Navigation structure
- [ ] Authentication screens (Login, OTP)
- [ ] Redux/state management setup
- [ ] API integration layer
- [ ] Offline storage setup (SQLite)

**Week 5-6: Core Features - Part 1**
- [ ] QR code generation script for vehicles
- [ ] QR scanner implementation
- [ ] Create deployment flow (basic version)
- [ ] Driver home dashboard
- [ ] My deployments list screen

**Deliverables:**
✅ Working backend API with authentication
✅ Mobile app with login and basic navigation
✅ QR scanning and deployment creation working

---

### **Phase 2: Attendance & GPS (3-4 weeks)**

**Week 1-2: GPS & Location Services**
- [ ] Location permissions handling
- [ ] GPS coordinates capture
- [ ] Geofencing logic implementation
- [ ] Location validation against registered locations
- [ ] Offline location queue (sync when online)

**Week 2-3: Attendance Features**
- [ ] Punch-in/out UI screens
- [ ] GPS location display
- [ ] Attendance history view
- [ ] Calendar view for monthly attendance
- [ ] Work hours calculation

**Week 4: Backend Enhancements**
- [ ] Attendance APIs with GPS validation
- [ ] Location-based attendance reports
- [ ] Anomaly detection (punch outside registered area)
- [ ] Manager notification system

**Deliverables:**
✅ Full attendance system with GPS tracking
✅ Location verification working
✅ Attendance reports for managers

---

### **Phase 3: Advanced Features (4-5 weeks)**

**Week 1-2: Real-Time Features**
- [ ] WebSocket integration for live updates
- [ ] Live deployment tracking on map
- [ ] Real-time KM counter
- [ ] Push notifications (FCM)
- [ ] In-app messaging/chat

**Week 3-4: Reimbursements & Expenses**
- [ ] Add reimbursement screen
- [ ] Receipt photo upload (camera/gallery)
- [ ] Expense type selection
- [ ] Approval workflow
- [ ] Reimbursement history

**Week 5: Team Lead Features**
- [ ] Team dashboard
- [ ] Team attendance monitoring
- [ ] Deployment approval interface
- [ ] Bulk vehicle assignment

**Deliverables:**
✅ Real-time tracking and notifications
✅ Complete reimbursement flow
✅ Team lead management features

---

### **Phase 4: Reports & Analytics (2-3 weeks)**

**Week 1-2: Reporting Engine**
- [ ] Deployment reports (daily/weekly/monthly)
- [ ] Attendance reports with GPS data
- [ ] Vehicle utilization reports
- [ ] Driver performance metrics
- [ ] Export to Excel/PDF

**Week 3: Dashboard Enhancements**
- [ ] Manager analytics dashboard
- [ ] Charts and visualizations
- [ ] Filter and search capabilities
- [ ] Custom date range reports

**Deliverables:**
✅ Comprehensive reporting system
✅ Manager analytics dashboard

---

### **Phase 5: Testing & Launch (3-4 weeks)**

**Week 1-2: Testing**
- [ ] Unit testing (Jest)
- [ ] Integration testing
- [ ] End-to-end testing (Detox)
- [ ] Performance testing
- [ ] Security audit
- [ ] User acceptance testing (UAT)

**Week 3: Deployment**
- [ ] Prepare privacy policy and terms of service documents
- [ ] Design app icons (all required sizes: 20x20 to 1024x1024)
- [ ] Create app store screenshots (all device sizes)
- [ ] Write app descriptions, keywords, and promotional text
- [ ] App Store submission (iOS) - Allow 24-48 hours for review
- [ ] Play Store submission (Android) - Allow few hours to 1 day
- [ ] Production server setup
- [ ] Database backup automation
- [ ] Monitoring and logging setup

**Week 4: Launch & Support**
- [ ] Soft launch to pilot users
- [ ] Gather feedback
- [ ] Bug fixes
- [ ] Training documentation
- [ ] Video tutorials

**Deliverables:**
✅ Apps live on App Store and Play Store
✅ Production-ready backend
✅ User documentation and training materials

---

## 6. Security Considerations

### 6.1 Authentication & Authorization
```javascript
// JWT Token Structure
{
  "user_id": 123,
  "emp_code": "EMP001",
  "role": "driver", // driver, team_lead, manager
  "team_lead_id": 5,
  "iat": 1234567890,
  "exp": 1234571490 // 1 hour expiry
}

// Role-based access control
const authorize = (roles) => {
  return (req, res, next) => {
    if (!roles.includes(req.user.role)) {
      return res.status(403).json({ error: 'Access denied' });
    }
    next();
  };
};

// Usage
app.post('/deployments/create', 
  authenticate, 
  authorize(['driver', 'team_lead']), 
  createDeployment
);
```

### 6.2 Data Privacy
- Encrypt GPS coordinates at rest
- GDPR compliance for location data
- User consent for location tracking
- Data retention policies (90 days for GPS logs)

### 6.3 API Security
- Rate limiting (100 requests/minute per user)
- Input validation and sanitization
- SQL injection prevention (parameterized queries)
- HTTPS only communication
- API key rotation policy

### 6.4 Mobile App Security
- Secure storage (Keychain/KeyStore) for tokens
- Certificate pinning for API calls
- Biometric authentication support
- App-level encryption for sensitive data
- Jailbreak/Root detection

---

## 7. Offline Capability

### 7.1 Offline-First Architecture

```javascript
// Offline queue implementation
class OfflineQueue {
  constructor() {
    this.queue = [];
    this.storageKey = '@ewego_offline_queue';
    this.loadFromStorage();
  }
  
  async loadFromStorage() {
    try {
      const AsyncStorage = require('@react-native-async-storage/async-storage').default;
      const data = await AsyncStorage.getItem(this.storageKey);
      if (data) {
        this.queue = JSON.parse(data);
      }
    } catch (error) {
      console.error('Failed to load queue from storage:', error);
    }
  }
  
  async saveToStorage() {
    try {
      const AsyncStorage = require('@react-native-async-storage/async-storage').default;
      await AsyncStorage.setItem(this.storageKey, JSON.stringify(this.queue));
    } catch (error) {
      console.error('Failed to save queue to storage:', error);
    }
  }
  
  async isOnline() {
    const NetInfo = require('@react-native-community/netinfo').default;
    const state = await NetInfo.fetch();
    return state.isConnected && state.isInternetReachable;
  }
  
  async addToQueue(action, data) {
    const queueItem = {
      id: Date.now(),
      action, // 'punch_in', 'punch_out', 'create_deployment'
      data,
      timestamp: new Date().toISOString(),
      synced: false
    };
    
    this.queue.push(queueItem);
    await this.saveToStorage();
    
    // Try to sync immediately
    if (await this.isOnline()) {
      this.syncQueue();
    }
  }
  
  async syncQueue() {
    const unsynced = this.queue.filter(item => !item.synced);
    
    for (const item of unsynced) {
      try {
        await api.post(`/${item.action}`, item.data);
        item.synced = true;
        item.syncedAt = new Date().toISOString();
      } catch (error) {
        console.error('Sync failed for item:', item.id);
      }
    }
    
    await this.saveToStorage();
    this.cleanOldSyncedItems();
  }
  
  cleanOldSyncedItems() {
    // Remove items synced more than 7 days ago
    const cutoff = new Date();
    cutoff.setDate(cutoff.getDate() - 7);
    
    this.queue = this.queue.filter(item => 
      !item.synced || new Date(item.syncedAt) > cutoff
    );
  }
}
```

### 7.2 Offline Scenarios

| Action | Offline Behavior | Sync Strategy |
|--------|------------------|---------------|
| **Punch In** | Store locally with GPS, show pending badge | Sync on connection, verify timestamp validity |
| **Punch Out** | Update local record, calculate hours offline | Sync complete record when online |
| **Scan QR** | Store vehicle data, create pending deployment | Show "Pending Sync" status, sync ASAP |
| **Create Deployment** | Queue with all details, assign temp ID | Replace temp ID with server ID on sync |
| **View Deployments** | Show cached data with "Last updated" time | Refresh when online, merge conflicts |
| **Add Reimbursement** | Store with local photo, compress image | Upload photo first, then create record |

---

## 8. Cost Estimation

### 8.1 Development Costs (India Market)

| Resource | Rate (₹/month) | Duration | Total Cost |
|----------|----------------|----------|------------|
| Senior React Native Developer | 1,20,000 | 5 months | ₹6,00,000 |
| Backend Developer (Node.js) | 80,000 | 4 months | ₹3,20,000 |
| UI/UX Designer | 60,000 | 2 months | ₹1,20,000 |
| QA/Tester | 50,000 | 2 months | ₹1,00,000 |
| Project Manager | 40,000 | 5 months | ₹2,00,000 |
| **Total Development Cost** | | | **₹13,40,000** |

### 8.2 Infrastructure Costs (Monthly)

| Service | Provider | Monthly Cost |
|---------|----------|--------------|
| Cloud Server (4GB RAM, 2 vCPU) | DigitalOcean/AWS | ₹3,000 |
| PostgreSQL RDS | AWS RDS | ₹2,500 |
| Redis Cache | AWS ElastiCache | ₹1,500 |
| File Storage (S3) | AWS S3 | ₹500 |
| Push Notifications | Firebase FCM | Free (up to 1M messages) |
| SSL Certificate | Let's Encrypt | Free |
| Domain | GoDaddy | ₹100 |
| Monitoring (Sentry) | Sentry | ₹2,000 |
| **Total Monthly** | | **₹9,600** |
| **Annual Infrastructure** | | **₹1,15,200** |

### 8.3 One-Time Costs

| Item | Cost |
|------|------|
| Apple Developer Account | ₹8,500/year |
| Google Play Developer Account | ₹1,600 (one-time) |
| SSL Certificate (if not free) | ₹5,000/year |
| QR Code Printing (500 weatherproof stickers) | ₹7,500 |
| Testing Devices (2 Android, 2 iOS) | ₹1,50,000 |
| **Total One-Time** | **₹1,80,100** |

### 8.4 Total Project Cost Summary

| Category | Cost |
|----------|------|
| Development | ₹13,40,000 |
| Infrastructure (Year 1) | ₹1,15,200 |
| One-Time Setup | ₹1,72,600 |
| **Total (Year 1)** | **₹16,27,800** |

---

## 9. KPIs and Success Metrics

### 9.1 Technical Metrics
- **App Performance**: Load time < 2 seconds
- **API Response Time**: < 500ms for 95% of requests
- **Uptime**: 99.5% availability
- **Crash-Free Rate**: > 99%
- **Location Accuracy**: Within 15 meters

### 9.2 Business Metrics
- **User Adoption**: 80% drivers active within 2 weeks
- **Deployment Creation Time**: Reduced from 5 minutes to 30 seconds
- **Attendance Accuracy**: 95% location verification rate
- **Manual Entry Reduction**: 70% fewer manual deployment entries
- **Reimbursement Processing Time**: Reduced by 50%

### 9.3 User Satisfaction
- **App Store Rating**: Target 4.5+/5.0
- **Daily Active Users**: 70% of registered drivers
- **Feature Usage**: QR scanning used in 90% of deployments
- **Support Tickets**: < 10 tickets per 100 users monthly

---

## 10. Risk Mitigation

### 10.1 Identified Risks

| Risk | Impact | Probability | Mitigation Strategy |
|------|--------|-------------|---------------------|
| GPS not working in vehicles | High | Medium | Fallback to manual location entry + manager approval |
| QR codes damaged/unreadable | Medium | High | Add manual vehicle selection option + QR code reprinting process |
| Network connectivity issues | High | High | Offline-first architecture + sync queue |
| Phone battery drain from GPS | Medium | Medium | Optimize location polling frequency + battery-saving mode |
| Driver phones with poor cameras | Medium | Medium | Support manual QR code entry + minimum camera spec requirements |
| Data privacy concerns | High | Low | Transparent data usage policy + user consent flows |
| Server downtime | High | Low | Auto-scaling + load balancing + 99.5% SLA |
| App Store rejection | Medium | Low | Follow guidelines strictly + pre-submission review |

### 10.2 Contingency Plans

**Plan A: Pilot Launch**
- Launch with 10 drivers and 2 team leads
- Gather feedback for 2 weeks
- Fix critical issues before full rollout

**Plan B: Phased Feature Rollout**
- Week 1: QR scanning only
- Week 2: Add attendance
- Week 3: Add reimbursements
- Week 4: Full feature set

**Plan C: Hybrid Manual + App Approach**
- Keep manual system running in parallel
- Gradual migration over 1 month
- Support both methods during transition

---

## 11. Post-Launch Roadmap

### 11.1 Version 1.1 (Month 2-3)
- [ ] Voice navigation integration (Google Maps/Waze)
- [ ] Multi-language support (Hindi, regional languages)
- [ ] Dark mode theme
- [ ] Biometric login (Face ID/Touch ID)
- [ ] In-app chat for driver-team lead communication

### 11.2 Version 1.2 (Month 4-6)
- [ ] AI-powered route optimization
- [ ] Predictive maintenance alerts (based on vehicle data)
- [ ] Gamification (driver leaderboards, achievements)
- [ ] Integration with fuel card systems
- [ ] Automated expense categorization using OCR

### 11.3 Version 2.0 (Month 7-12)
- [ ] Fleet dashboard with live map
- [ ] Predictive analytics for deployment planning
- [ ] Integration with accounting software (Tally, QuickBooks)
- [ ] Client portal for deployment tracking
- [ ] Driver safety scoring system
- [ ] Wearable device support (smartwatch for quick punch-in)

---

## 12. Competitive Analysis

### 12.1 Similar Apps in Market

| App | Features | Pricing | Gaps |
|-----|----------|---------|------|
| **Tookan** | Fleet tracking, task assignment | $49/month | No QR code deployment, No GPS attendance |
| **Track-POD** | Delivery tracking, signatures | $39/month | Complex UI, No attendance |
| **Zeo Route Planner** | Route optimization | $29/month | No deployment management |
| **Zoho Fleet** | Vehicle tracking, expense | $20/month | No QR scanning, Limited customization |

### 12.2 Our Competitive Advantage
✅ **Custom-built for EV logistics workflow**
✅ **QR code-based instant deployment creation**
✅ **Integrated GPS attendance with location verification**
✅ **Offline-first architecture**
✅ **No per-user licensing (one-time dev cost)**
✅ **Full control over data and features**

---

## 13. Training & Documentation

### 13.1 Driver Training Plan
**Duration: 1 hour per batch (10 drivers)**

1. **App Installation** (5 minutes)
   - Download from store
   - Login with credentials
   - Grant permissions

2. **QR Scanning Demo** (15 minutes)
   - Locate QR code on vehicle
   - Open scanner
   - Create deployment
   - Common issues troubleshooting

3. **Attendance Tracking** (15 minutes)
   - Punch in process
   - Location verification
   - Punch out process
   - View attendance history

4. **Other Features** (15 minutes)
   - Add reimbursements
   - View deployment history
   - Contact support

5. **Q&A** (10 minutes)

**Training Materials:**
- Video tutorial (Hindi + English)
- Printed quick reference card
- WhatsApp support group
- FAQ document

### 13.2 Team Lead Training
**Duration: 2 hours**
- Team management features
- Deployment monitoring
- Attendance review and approval
- Report generation
- Handling exceptions

### 13.3 Manager Training
**Duration: 1.5 hours**
- Dashboard overview
- Analytics interpretation
- Report generation
- System configuration
- User management

---

## 14. Support & Maintenance

### 14.1 Support Structure

**Tier 1: In-App Help**
- FAQ section
- Video tutorials
- Chatbot for common queries

**Tier 2: WhatsApp Support**
- Dedicated support number
- Response time: < 30 minutes
- Operating hours: 6 AM - 10 PM

**Tier 3: Technical Support**
- Email: support@ewlogistics.com
- Phone: +91-XXXX-XXXXX
- Critical issues: 24/7 on-call engineer

### 14.2 Maintenance Plan

**Daily:**
- Monitor server health
- Check error logs
- Review user-reported issues

**Weekly:**
- Database backup verification
- Performance metrics review
- User feedback analysis

**Monthly:**
- Security patches
- Dependency updates
- Feature usage analytics
- Cost optimization review

**Quarterly:**
- Major feature releases
- UI/UX improvements
- Performance optimization
- User satisfaction survey

---

## 15. Next Steps & Action Plan

### Immediate Actions (Week 1)

1. **Stakeholder Approval**
   - [ ] Review this document with management
   - [ ] Get budget approval
   - [ ] Define success criteria

2. **Team Formation**
   - [ ] Hire/assign developers
   - [ ] Set up project management tools (Jira/Trello)
   - [ ] Create development environment

3. **Technical Setup**
   - [ ] Provision servers
   - [ ] Set up Git repositories
   - [ ] Configure CI/CD pipelines

4. **Design Phase**
   - [ ] Create wireframes
   - [ ] Design mockups
   - [ ] Get user feedback on designs

### Week 2-4: Sprint Planning
- Define user stories
- Create technical architecture diagram
- Set up development sprints
- Begin Phase 1 development

---

## 16. Conclusion

This mobile app will transform your EV logistics operations by:

🚀 **Reducing deployment creation time by 90%** (from 5 min to 30 sec)
📱 **Eliminating manual data entry errors** through QR code automation
📍 **Ensuring accurate attendance tracking** with GPS verification
💰 **Streamlining reimbursement processing** with digital receipts
📊 **Providing real-time visibility** to managers and team leads

**ROI Projection:**
- **Development Investment**: ₹16.28 lakhs (one-time)
- **Monthly Operational Savings**:
  - Time savings: 50 hours/month (₹50,000 value)
  - Error reduction: 80% fewer deployment mistakes (₹30,000 value)
  - Fuel optimization from better route planning (₹20,000 value)
  - Reduced paperwork and manual processing (₹10,000 value)
  - **Total Monthly Savings: ₹1,10,000**
- **Payback Period**: 15 months (₹16,28,000 ÷ ₹1,10,000/month)
- **Year 2 onwards**: ₹13.20 lakhs annual savings (₹1,10,000 × 12) minus ₹1.15L infrastructure = **₹12.05 lakhs net profit/year**
- **3-Year ROI**: 320% return on investment

**Recommended Next Step:**
Approve this plan and initiate a **2-week design sprint** to create app mockups and validate with 5-10 pilot users before full development begins.

---

## Appendix

### A. Database Schema Changes Required

```sql
-- 1. Add GPS columns to Attendance
ALTER TABLE Attendance 
ADD COLUMN punch_in_latitude DECIMAL(10, 8),
ADD COLUMN punch_in_longitude DECIMAL(11, 8),
ADD COLUMN punch_out_latitude DECIMAL(10, 8),
ADD COLUMN punch_out_longitude DECIMAL(11, 8),
ADD COLUMN punch_in_accuracy DECIMAL(6, 2),
ADD COLUMN punch_out_accuracy DECIMAL(6, 2),
ADD COLUMN is_location_verified BOOLEAN DEFAULT false,
ADD COLUMN device_info JSONB;

-- 2. Add geolocation to Locations
ALTER TABLE Locations
ADD COLUMN latitude DECIMAL(10, 8),
ADD COLUMN longitude DECIMAL(11, 8),
ADD COLUMN geofence_radius_meters INT DEFAULT 100;

-- 3. Add QR code reference to Vehicles
ALTER TABLE Vehicles
ADD COLUMN qr_code_url VARCHAR(500),
ADD COLUMN qr_code_generated_at TIMESTAMP;

-- 4. Create mobile sessions table
CREATE TABLE mobile_sessions (
    session_id SERIAL PRIMARY KEY,
    emp_id INT REFERENCES Employees(id),
    device_id VARCHAR(255) UNIQUE NOT NULL,
    device_type VARCHAR(50), -- 'ios', 'android'
    device_model VARCHAR(100),
    app_version VARCHAR(20),
    fcm_token VARCHAR(500), -- For push notifications
    last_active_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT true
);

-- 5. Create offline sync queue table
CREATE TABLE sync_queue (
    queue_id SERIAL PRIMARY KEY,
    emp_id INT REFERENCES Employees(id),
    action_type VARCHAR(50), -- 'punch_in', 'punch_out', 'create_deployment'
    payload JSONB,
    client_timestamp TIMESTAMP,
    server_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    synced BOOLEAN DEFAULT false,
    error_message TEXT
);

-- 6. Add indexes for performance
CREATE INDEX idx_attendance_emp_date ON Attendance(emp_id, start_datetime);
CREATE INDEX idx_attendance_location ON Attendance(location_id) WHERE location_id IS NOT NULL;
CREATE INDEX idx_deployments_driver_date ON Deployments(driver_id, date);
CREATE INDEX idx_mobile_sessions_emp ON mobile_sessions(emp_id);
CREATE INDEX idx_sync_queue_emp_synced ON sync_queue(emp_id, synced);
```

### B. API Endpoints Summary

```
Authentication:
POST   /api/v1/auth/send-otp
POST   /api/v1/auth/verify-otp
POST   /api/v1/auth/refresh-token
POST   /api/v1/auth/logout

Deployments:
POST   /api/v1/deployments/scan-vehicle
POST   /api/v1/deployments/create
GET    /api/v1/deployments/my-active
GET    /api/v1/deployments/my-history
PATCH  /api/v1/deployments/:id/complete
GET    /api/v1/deployments/:id

Attendance:
POST   /api/v1/attendance/punch-in
POST   /api/v1/attendance/punch-out
GET    /api/v1/attendance/my-status
GET    /api/v1/attendance/my-history
GET    /api/v1/attendance/team (Team Lead only)

Vehicles:
GET    /api/v1/vehicles
GET    /api/v1/vehicles/:id
GET    /api/v1/vehicles/available
POST   /api/v1/vehicles/generate-qr (Admin only)

Employees:
GET    /api/v1/employees/me
PATCH  /api/v1/employees/me
GET    /api/v1/employees/team (Team Lead only)

Clients:
GET    /api/v1/clients

Reimbursements:
POST   /api/v1/reimbursements
GET    /api/v1/reimbursements/my-history
POST   /api/v1/reimbursements/upload-receipt
GET    /api/v1/reimbursements/pending (Manager only)
PATCH  /api/v1/reimbursements/:id/approve (Manager only)

Locations:
GET    /api/v1/locations
GET    /api/v1/locations/nearest

Reports:
GET    /api/v1/reports/deployments (Manager/Team Lead)
GET    /api/v1/reports/attendance (Manager/Team Lead)
GET    /api/v1/reports/vehicle-utilization (Manager)
```

### C. Technology Documentation Links

- **React Native**: https://reactnative.dev/
- **Node.js + Express**: https://expressjs.com/
- **PostgreSQL**: https://www.postgresql.org/docs/
- **Redis**: https://redis.io/documentation
- **JWT Authentication**: https://jwt.io/
- **Geolocation Service**: https://github.com/Agontuk/react-native-geolocation-service
- **QR Code Scanner (Vision Camera)**: https://github.com/mrousavy/react-native-vision-camera
- **QR Code Scanner (Alternative)**: https://github.com/teslamotors/react-native-camera-kit
- **AsyncStorage**: https://github.com/react-native-async-storage/async-storage
- **NetInfo**: https://github.com/react-native-netinfo/react-native-netinfo
- **Geolib**: https://github.com/manuelbieh/geolib
- **Firebase Cloud Messaging**: https://firebase.google.com/docs/cloud-messaging

---

**Document Version**: 1.1 (Corrected)  
**Last Updated**: February 2, 2026  
**Prepared By**: AI Development Team  
**For**: EV Logistics Management

**Revision History:**
- v1.1 (Feb 2, 2026): Fixed ROI calculation, updated to modern libraries, added helper function implementations, corrected PostgreSQL requirements
- v1.0 (Feb 2, 2026): Initial version

