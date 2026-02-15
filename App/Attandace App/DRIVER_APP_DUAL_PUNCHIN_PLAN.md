# Driver-Focused Mobile App - Dual Punch-In System 🚛

**Version:** 1.0 Driver Edition  
**Date:** February 10, 2026  
**Enhancement:** Parking + Client Hub Attendance Tracking

---

## 🎯 Enhanced Feature Overview

### Current Demo vs Enhanced Driver App

| Feature | Current Demo | Enhanced Driver App |
|---------|--------------|---------------------|
| **Attendance** | Single punch-in/out | **Dual System**: Parking + Client Hub |
| **QR Scanner** | ✅ Vehicle scanning | ✅ Same + Client QR codes |
| **Deployment** | ✅ Create deployment | ✅ Enhanced with auto-timing |
| **GPS Tracking** | Basic location | ✅ Journey tracking (4 checkpoints) |
| **Reports** | Basic list | ✅ Daily journey timeline |

---

## 📋 New Attendance System Architecture

### **Two-Level Punch System**

#### **Level 1: Parking Attendance (Work Day Start/End)**
**Purpose:** Track when driver arrives/leaves company parking hub

**Use Cases:**
- Driver arrives at parking hub at 8:00 AM → **Parking Punch-In**
- Driver finishes work day and leaves parking → **Parking Punch-Out**

**Business Value:**
- Track actual working hours
- Calculate overtime
- Monitor punctuality
- Payroll integration

---

#### **Level 2: Client Hub Attendance (Delivery Tracking)**
**Purpose:** Track when driver reaches/leaves each client's origin hub

**Use Cases:**
- Driver reaches Amazon warehouse at 9:30 AM → **Client Hub Punch-In**
- Driver completes loading and leaves Amazon at 11:00 AM → **Client Hub Punch-Out**
- Driver reaches Flipkart hub at 2:00 PM → **Client Hub Punch-In**
- Driver leaves Flipkart at 4:00 PM → **Client Hub Punch-Out**

**Business Value:**
- Track time spent at each client location
- Calculate client-wise delivery efficiency
- Invoice clients for time-based charges
- Analyze loading/unloading times
- Detect delays or bottlenecks

---

## 🔄 Complete Driver Journey Flow

### **Typical Day Workflow**

```
┌─────────────────────────────────────────────────────────────┐
│  Driver's Daily Journey Timeline                             │
└─────────────────────────────────────────────────────────────┘

1️⃣  08:00 AM → 📍 PARKING PUNCH-IN (AALI Parking Hub)
    ↓
    Driver opens app, system detects parking hub location
    Punches in for the day
    Status: "On Duty"

2️⃣  08:15 AM → 📷 SCAN VEHICLE QR CODE
    ↓
    Scans assigned vehicle (MH-01-AB-1234)
    System validates vehicle availability

3️⃣  08:20 AM → 📋 CREATE DEPLOYMENT
    ↓
    Selects client: Amazon Logistics
    System records deployment start time
    Route: AALI Hub → Amazon Origin Hub

4️⃣  09:30 AM → 🏢 CLIENT HUB PUNCH-IN (Amazon Origin Hub)
    ↓
    Arrives at client location
    System detects Amazon hub GPS coordinates
    Punches in at client hub
    Status: "At Client Location - Amazon"

5️⃣  11:00 AM → 🏢 CLIENT HUB PUNCH-OUT (Amazon Origin Hub)
    ↓
    Loading completed, ready to deliver
    Punches out from client hub
    Duration at client: 1h 30m
    Status: "In Transit"

6️⃣  12:30 PM → 🍽️ LUNCH BREAK (Optional)
    ↓
    Can log break time in app

7️⃣  01:30 PM → 📋 CREATE SECOND DEPLOYMENT (Flipkart)
    ↓
    Scans vehicle QR again
    Creates deployment for Flipkart
    
    02:00 PM → 🏢 CLIENT HUB PUNCH-IN (Flipkart Hub)
    ↓
    Arrives at Flipkart origin hub
    Punches in at client location

8️⃣  04:00 PM → 🏢 CLIENT HUB PUNCH-OUT (Flipkart Hub)
    ↓
    Completed second delivery
    Punches out from Flipkart
    Duration at client: 2h 00m

9️⃣  05:00 PM → 📍 PARKING PUNCH-OUT (AALI Parking Hub)
    ↓
    Returns to parking hub
    Punches out for the day
    Total working hours: 9h 00m
    Status: "Off Duty"

┌─────────────────────────────────────────────────────────────┐
│  Day Summary                                                 │
├─────────────────────────────────────────────────────────────┤
│  Total Work Hours: 9h 00m                                    │
│  Time at Clients: 3h 30m (1h30m + 2h00m)                   │
│  Driving Time: ~3h 00m                                       │
│  Other: 2h 30m (breaks, vehicle inspection, etc.)          │
│  Deployments: 2                                              │
│  KMs Driven: 127 km                                          │
└─────────────────────────────────────────────────────────────┘
```

---

## 🗄️ Database Schema Changes

### **Option 1: Single Table with Type (Recommended)**

```sql
-- Enhanced Attendance table with punch type
CREATE TYPE attendance_type_enum AS ENUM ('Parking', 'ClientHub');
CREATE TYPE attendance_status_enum AS ENUM ('Active', 'Completed');

ALTER TABLE Attendance ADD COLUMN attendance_type attendance_type_enum DEFAULT 'Parking';
ALTER TABLE Attendance ADD COLUMN deployment_id INT;
ALTER TABLE Attendance ADD COLUMN client_id INT;
ALTER TABLE Attendance ADD COLUMN status attendance_status_enum DEFAULT 'Active';
ALTER TABLE Attendance ADD COLUMN gps_in_lat DECIMAL(10, 8);
ALTER TABLE Attendance ADD COLUMN gps_in_lng DECIMAL(11, 8);
ALTER TABLE Attendance ADD COLUMN gps_out_lat DECIMAL(10, 8);
ALTER TABLE Attendance ADD COLUMN gps_out_lng DECIMAL(11, 8);

-- Add foreign keys (allow NULL for parking-only attendance)
ALTER TABLE Attendance 
  ADD CONSTRAINT fk_attendance_deployment FOREIGN KEY (deployment_id) REFERENCES Deployments(id) ON DELETE SET NULL,
  ADD CONSTRAINT fk_attendance_client FOREIGN KEY (client_id) REFERENCES Clients(id) ON DELETE SET NULL;

-- Create index for faster queries
CREATE INDEX idx_attendance_type ON Attendance(attendance_type);
CREATE INDEX idx_attendance_date ON Attendance(DATE(start_datetime));
CREATE INDEX idx_attendance_deployment ON Attendance(deployment_id);
```

**Updated Attendance Table Structure:**
```
Attendance Table (Enhanced)
├── attendance_id (PK)
├── emp_id (FK → Employees)
├── attendance_type ('Parking' or 'ClientHub')  ← NEW
├── deployment_id (FK → Deployments) ← NEW
├── client_id (FK → Clients) ← NEW
├── start_datetime
├── end_datetime
├── location_id (FK → Locations)
├── status ('Active' or 'Completed') ← NEW
├── gps_in_lat ← NEW
├── gps_in_lng ← NEW
├── gps_out_lat ← NEW
└── gps_out_lng ← NEW
```

**Sample Data:**
```sql
-- Parking punch-in (start of day)
INSERT INTO Attendance (emp_id, attendance_type, start_datetime, location_id, status, gps_in_lat, gps_in_lng)
VALUES (25, 'Parking', '2026-02-10 08:00:00', 1, 'Active', 28.7041, 77.1025);

-- Client hub punch-in (arrived at Amazon)
INSERT INTO Attendance (emp_id, attendance_type, deployment_id, client_id, start_datetime, location_id, status, gps_in_lat, gps_in_lng)
VALUES (25, 'ClientHub', 145, 1, '2026-02-10 09:30:00', 19, 'Active', 28.5562, 77.1000);

-- Client hub punch-out (left Amazon)
UPDATE Attendance 
SET end_datetime = '2026-02-10 11:00:00', 
    status = 'Completed',
    gps_out_lat = 28.5562,
    gps_out_lng = 77.1001
WHERE attendance_id = 1502;

-- Parking punch-out (end of day)
UPDATE Attendance 
SET end_datetime = '2026-02-10 17:00:00',
    status = 'Completed',
    gps_out_lat = 28.7042,
    gps_out_lng = 77.1026
WHERE attendance_id = 1501;
```

---

### **Option 2: Separate Tables (Alternative)**

```sql
-- Keep existing Attendance for parking punch
-- Rename it for clarity
ALTER TABLE Attendance RENAME TO ParkingAttendance;

-- Create new table for client hub attendance
CREATE TABLE ClientHubAttendance (
    id SERIAL PRIMARY KEY,
    emp_id INT NOT NULL,
    deployment_id INT NOT NULL,
    client_id INT NOT NULL,
    arrival_datetime TIMESTAMP,
    departure_datetime TIMESTAMP,
    client_location_id INT,
    duration_minutes INT,
    gps_arrival_lat DECIMAL(10, 8),
    gps_arrival_lng DECIMAL(11, 8),
    gps_departure_lat DECIMAL(10, 8),
    gps_departure_lng DECIMAL(11, 8),
    FOREIGN KEY (emp_id) REFERENCES Employees(id),
    FOREIGN KEY (deployment_id) REFERENCES Deployments(id),
    FOREIGN KEY (client_id) REFERENCES Clients(id),
    FOREIGN KEY (client_location_id) REFERENCES Locations(id)
);
```

**✅ Recommendation: Use Option 1** (single table with type field)
- Simpler queries
- Easier to get complete timeline
- Less code duplication

---

## 📱 Enhanced Mobile App UI/UX

### **Updated Screen Structure**

```
Driver App Screens (Enhanced)
├── 🔐 Login Screen (Same)
├── 🏠 Dashboard Screen (Enhanced)
│   ├── Parking Attendance Status Badge (NEW)
│   ├── Active Client Punch Status (NEW)
│   └── Today's Timeline Summary (NEW)
├── 📷 QR Scanner (Same)
├── 📋 Deployment Form (Enhanced with auto-timing)
├── ⏰ Parking Attendance Screen (NEW - replaces old attendance)
├── 🏢 Client Hub Punch Screen (NEW)
├── 📊 My Deployments (Enhanced with timeline)
└── 📈 Daily Journey Report (NEW)
```

---

### **Enhanced Dashboard Screen**

```typescript
// Dashboard with dual attendance status

<DashboardScreen>
  {/* Status Bar */}
  <StatusBar time="09:45" />
  
  {/* Header */}
  <Header>
    Welcome back, Prithvi Raj
    <Badge color="green">On Duty - Parking ✓</Badge>
    <Badge color="blue">At Client - Amazon 🏢</Badge>
  </Header>
  
  {/* Enhanced Stats Grid */}
  <StatsGrid>
    <StatCard icon="⏰" label="Work Hours Today" value="1h 45m" />
    <StatCard icon="🏢" label="Time at Clients" value="1h 15m" />
    <StatCard icon="📋" label="Deployments" value="2" />
    <StatCard icon="🚗" label="KMs Driven" value="45 km" />
  </StatsGrid>
  
  {/* Timeline Today (NEW) */}
  <TimelineCard>
    <Title>Today's Journey</Title>
    <TimelineItem status="completed">
      📍 Parking Punch-In - 08:00 AM
    </TimelineItem>
    <TimelineItem status="completed">
      🚗 Started Deployment #DEP-145 - 08:20 AM
    </TimelineItem>
    <TimelineItem status="active">
      🏢 At Amazon Hub - 09:30 AM (15 mins)
    </TimelineItem>
    <TimelineItem status="pending">
      📍 Parking Punch-Out - Pending
    </TimelineItem>
  </TimelineCard>
  
  {/* Quick Actions - Contextual */}
  <QuickActions>
    {parkingPunchStatus === 'not_punched' && (
      <ActionButton primary>📍 Parking Punch-In</ActionButton>
    )}
    
    {parkingPunchStatus === 'active' && !hasActiveDeployment && (
      <ActionButton>📷 Scan Vehicle QR</ActionButton>
    )}
    
    {hasActiveDeployment && !atClientHub && (
      <ActionButton highlight>🏢 Punch-In at Client Hub</ActionButton>
    )}
    
    {atClientHub && (
      <ActionButton warning>🏢 Punch-Out from Client Hub</ActionButton>
    )}
  </QuickActions>
</DashboardScreen>
```

---

### **NEW: Parking Attendance Screen**

```typescript
// Separate screen for daily parking punch-in/out

<ParkingAttendanceScreen>
  <Header>Parking Attendance</Header>
  
  <LocationCard>
    <Icon>📍</Icon>
    <Title>AALI Parking Hub</Title>
    <GPS>
      Lat: 28.7041° N
      Lng: 77.1025° E
      Accuracy: ± 12 meters
    </GPS>
    <Status>Inside Geofence ✓</Status>
  </LocationCard>
  
  {/* Not Punched In */}
  {!isPunchedIn && (
    <PunchButton color="green" onPress={parkingPunchIn}>
      🟢 PUNCH IN (Start Work Day)
    </PunchButton>
  )}
  
  {/* Already Punched In */}
  {isPunchedIn && (
    <>
      <ActiveCard>
        <Badge>✅ On Duty</Badge>
        <TimeDisplay>
          <Label>Punched In</Label>
          <Time>08:00 AM</Time>
        </TimeDisplay>
        <DurationDisplay>
          <Label>Duration</Label>
          <Time>1h 45m</Time>
        </DurationDisplay>
      </ActiveCard>
      
      <PunchButton color="red" onPress={parkingPunchOut}>
        🔴 PUNCH OUT (End Work Day)
      </PunchButton>
      
      <Warning>
        ⚠️ Make sure all deployments are completed before punching out
      </Warning>
    </>
  )}
</ParkingAttendanceScreen>
```

---

### **NEW: Client Hub Punch Screen**

```typescript
// New screen for client hub attendance

<ClientHubPunchScreen>
  <Header>Client Hub Attendance</Header>
  
  {/* Show active deployment */}
  <DeploymentCard>
    <Title>Active Deployment: #DEP-145</Title>
    <Client>Amazon Logistics</Client>
    <Vehicle>MH-01-AB-1234</Vehicle>
    <StartTime>Started: 08:20 AM</StartTime>
  </DeploymentCard>
  
  {/* Current location detection */}
  <LocationCard>
    <Icon>🏢</Icon>
    <Title>Amazon Origin Hub</Title>
    <Address>Sector 18, Gurugram</Address>
    <GPS>
      Lat: 28.5562° N
      Lng: 77.1000° E
      Distance from hub: 8 meters ✓
    </GPS>
  </LocationCard>
  
  {/* Not punched in at client */}
  {!isAtClient && (
    <>
      <InfoBox>
        <Icon>ℹ️</Icon>
        <Text>
          Punch in when you arrive at the client's origin hub.
          This helps track loading/unloading time.
        </Text>
      </InfoBox>
      
      <PunchButton 
        color="blue" 
        onPress={clientHubPunchIn}
        disabled={!isNearClientHub}
      >
        🏢 PUNCH IN AT CLIENT HUB
      </PunchButton>
      
      {!isNearClientHub && (
        <Warning>
          📍 You must be within 100 meters of client hub to punch in
        </Warning>
      )}
    </>
  )}
  
  {/* Already at client */}
  {isAtClient && (
    <>
      <ActiveCard color="blue">
        <Badge>🏢 At Client Location</Badge>
        <TimeDisplay>
          <Label>Arrived At</Label>
          <Time>09:30 AM</Time>
        </TimeDisplay>
        <DurationDisplay>
          <Label>Time at Hub</Label>
          <Time color="blue">0h 15m</Time>
        </DurationDisplay>
      </ActiveCard>
      
      <ChecklistCard>
        <Title>Before Punching Out:</Title>
        <CheckItem checked>✓ Vehicle loaded</CheckItem>
        <CheckItem>☐ Documents signed</CheckItem>
        <CheckItem>☐ Route confirmed</CheckItem>
      </ChecklistCard>
      
      <PunchButton 
        color="orange" 
        onPress={clientHubPunchOut}
      >
        🚪 PUNCH OUT FROM CLIENT HUB
      </PunchButton>
    </>
  )}
</ClientHubPunchScreen>
```

---

## 🔌 Enhanced Backend API Endpoints

### **New/Modified Endpoints**

```javascript
// ==========================================
// PARKING ATTENDANCE APIs
// ==========================================

/**
 * POST /api/attendance/parking/punch-in
 * Start work day - parking arrival
 */
router.post('/attendance/parking/punch-in', authenticateToken, async (req, res) => {
  const { latitude, longitude, locationId } = req.body;
  const empId = req.user.empId;
  
  // Validation 1: Check if already punched in today (active)
  const existing = await pool.query(
    `SELECT attendance_id FROM Attendance
     WHERE emp_id = $1 
     AND attendance_type = 'Parking'
     AND DATE(start_datetime) = CURRENT_DATE
     AND status = 'Active'`,
    [empId]
  );
  
  // Validation 2: Check if already completed parking attendance today
  const completedToday = await pool.query(
    `SELECT attendance_id FROM Attendance
     WHERE emp_id = $1 
     AND attendance_type = 'Parking'
     AND DATE(start_datetime) = CURRENT_DATE
     AND status = 'Completed'`,
    [empId]
  );
  
  if (completedToday.rows.length > 0) {
    return res.status(400).json({ 
      error: 'Already punched in/out today. Cannot punch in again.',
      message: 'You have already completed parking attendance for today'
    });
  }
  
  if (existing.rows.length > 0) {
    return res.status(400).json({ 
      error: 'Already punched in at parking today',
      attendanceId: existing.rows[0].attendance_id
    });
  }
  
  // Validation: Check geofence (within 100m of parking hub)
  // Note: Add latitude/longitude columns to Locations table OR use GPS from request
  const parkingHub = await pool.query(
    `SELECT id, title FROM Locations WHERE id = $1`,
    [locationId]
  );
  
  // For now, use hardcoded coordinates for parking hub (AALI)
  // TODO: Store coordinates in Locations table
  const hubCoordinates = {
    1: { lat: 28.7041, lng: 77.1025 } // AALI Parking Hub
  };
  
  const distance = calculateDistance(
    latitude, longitude,
    hubCoordinates[locationId].lat, hubCoordinates[locationId].lng
  );
  
  // Helper function (add to utils)
  // Uses Haversine formula to calculate distance between two GPS points
  // function calculateDistance(lat1, lon1, lat2, lon2) { ... }
  
  if (distance > 100) { // 100 meters
    return res.status(400).json({
      error: 'You are too far from parking hub',
      distance: Math.round(distance),
      maxDistance: 100
    });
  }
  
  // Create parking attendance record
  const result = await pool.query(
    `INSERT INTO Attendance 
     (emp_id, attendance_type, start_datetime, location_id, status, 
      gps_in_lat, gps_in_lng)
     VALUES ($1, 'Parking', NOW(), $2, 'Active', $3, $4)
     RETURNING attendance_id, start_datetime`,
    [empId, locationId, latitude, longitude]
  );
  
  res.json({
    success: true,
    message: 'Parking punch-in successful',
    attendance: result.rows[0],
    type: 'parking'
  });
});

/**
 * POST /api/attendance/parking/punch-out
 * End work day - parking departure
 */
router.post('/attendance/parking/punch-out', authenticateToken, async (req, res) => {
  const { latitude, longitude } = req.body;
  const empId = req.user.empId;
  
  // Check for active deployments
  const activeDeployments = await pool.query(
    `SELECT id FROM Deployments
     WHERE driver_id = $1 
     AND DATE(date) = CURRENT_DATE
     AND end_time IS NULL`,
    [empId]
  );
  
  if (activeDeployments.rows.length > 0) {
    return res.status(400).json({
      error: 'Cannot punch out - active deployments pending',
      activeDeployments: activeDeployments.rows.length
    });
  }
  
  // Check for active client hub attendance
  const activeClientPunch = await pool.query(
    `SELECT attendance_id FROM Attendance
     WHERE emp_id = $1
     AND attendance_type = 'ClientHub'
     AND status = 'Active'`,
    [empId]
  );
  
  if (activeClientPunch.rows.length > 0) {
    return res.status(400).json({
      error: 'Cannot punch out - still at client hub',
      message: 'Please punch out from client hub first'
    });
  }
  
  // Update parking attendance
  const result = await pool.query(
    `UPDATE Attendance
     SET end_datetime = NOW(),
         status = 'Completed',
         gps_out_lat = $2,
         gps_out_lng = $3
     WHERE emp_id = $1
     AND attendance_type = 'Parking'
     AND DATE(start_datetime) = CURRENT_DATE
     AND status = 'Active'
     RETURNING attendance_id, start_datetime, end_datetime`,
    [empId, latitude, longitude]
  );
  
  if (result.rows.length === 0) {
    return res.status(400).json({ error: 'No active parking attendance found' });
  }
  
  const attendance = result.rows[0];
  const duration = calculateDuration(attendance.start_datetime, attendance.end_datetime);
  
  res.json({
    success: true,
    message: 'Parking punch-out successful',
    attendance: {
      ...attendance,
      duration
    },
    type: 'parking'
  });
});

// ==========================================
// CLIENT HUB ATTENDANCE APIs
// ==========================================

/**
 * POST /api/attendance/client-hub/punch-in
 * Arrived at client origin hub
 */
router.post('/attendance/client-hub/punch-in', authenticateToken, async (req, res) => {
  const { deploymentId, latitude, longitude } = req.body;
  const empId = req.user.empId;
  
  // Get deployment details
  const deployment = await pool.query(
    `SELECT d.id, d.client_id, c.name as client_name, 
            l.id as client_location_id, l.title as location_name
     FROM Deployments d
     JOIN Clients c ON d.client_id = c.id
     JOIN Locations l ON c.location_id = l.id
     WHERE d.id = $1 AND d.driver_id = $2`,
    [deploymentId, empId]
  );
  
  // TODO: Store actual GPS coordinates in Locations table
  // For now, use mapping of known client hub coordinates
  const clientHubCoordinates = {
    19: { lat: 28.5562, lng: 77.1000 }, // Amazon Hub (example)
    20: { lat: 28.4595, lng: 77.0266 }, // Flipkart Hub (example)
    // Add more as needed
  };
  
  const dep = deployment.rows[0];
  const { lat: hub_lat, lng: hub_lng } = clientHubCoordinates[dep.client_location_id] || { lat: null, lng: null };
  
  if (!hub_lat || !hub_lng) {
    return res.status(500).json({ 
      error: 'Client hub coordinates not configured',
      message: 'Please contact admin to configure client location'
    });
  }
  
  if (deployment.rows.length === 0) {
    return res.status(404).json({ error: 'Deployment not found' });
  }
  
  const dep = deployment.rows[0];
  
  // Validate geofence
  const distance = calculateDistance(
    latitude, longitude,
    hub_lat, hub_lng
  );
  
  if (distance > 100) { // 100 meters
    return res.status(400).json({
      error: 'You are too far from client hub',
      distance: Math.round(distance),
      maxDistance: 100,
      clientName: dep.client_name
    });
  }
  
  // Check if already punched in at this client
  const existing = await pool.query(
    `SELECT id FROM Attendance
     WHERE emp_id = $1
     AND deployment_id = $2
     AND attendance_type = 'ClientHub'
     AND status = 'Active'`,
    [empId, deploymentId]
  );
  
  if (existing.rows.length > 0) {
    return res.status(400).json({
      error: 'Already punched in at this client hub'
    });
  }
  
  // Create client hub attendance
  const result = await pool.query(
    `INSERT INTO Attendance
     (emp_id, attendance_type, deployment_id, client_id, 
      start_datetime, location_id, status, gps_in_lat, gps_in_lng)
     VALUES ($1, 'ClientHub', $2, $3, NOW(), $4, 'Active', $5, $6)
     RETURNING attendance_id, start_datetime`,
    [empId, deploymentId, dep.client_id, dep.client_location_id, latitude, longitude]
  );
  
  res.json({
    success: true,
    message: `Punched in at ${dep.client_name}`,
    attendance: result.rows[0],
    client: dep.client_name,
    type: 'client_hub'
  });
});

/**
 * POST /api/attendance/client-hub/punch-out
 * Leaving client origin hub
 */
router.post('/attendance/client-hub/punch-out', authenticateToken, async (req, res) => {
  const { attendanceId, latitude, longitude } = req.body;
  const empId = req.user.empId;
  
  // Update client hub attendance
  const result = await pool.query(
    `UPDATE Attendance
     SET end_datetime = NOW(),
         status = 'Completed',
         gps_out_lat = $2,
         gps_out_lng = $3
     WHERE attendance_id = $1
     AND emp_id = $4
     AND attendance_type = 'ClientHub'
     AND status = 'Active'
     RETURNING attendance_id, start_datetime, end_datetime, client_id`,
    [attendanceId, latitude, longitude, empId]
  );
  
  if (result.rows.length === 0) {
    return res.status(400).json({ error: 'No active client hub attendance found' });
  }
  
  const attendance = result.rows[0];
  const duration = calculateDuration(attendance.start_datetime, attendance.end_datetime);
  
  // Get client name
  const client = await pool.query(
    'SELECT name FROM Clients WHERE id = $1',
    [attendance.client_id]
  );
  
  res.json({
    success: true,
    message: `Punched out from ${client.rows[0].name}`,
    attendance: {
      ...attendance,
      duration
    },
    type: 'client_hub'
  });
});

/**
 * GET /api/attendance/status/complete
 * Get complete attendance status (parking + client hub)
 */
router.get('/attendance/status/complete', authenticateToken, async (req, res) => {
  const empId = req.user.empId;
  const today = new Date().toISOString().split('T')[0];
  
  // Get parking attendance
  const parkingAttendance = await pool.query(
    `SELECT a.*, l.title as location_name
     FROM Attendance a
     LEFT JOIN Locations l ON a.location_id = l.id
     WHERE a.emp_id = $1
     AND a.attendance_type = 'Parking'
     AND DATE(a.start_datetime) = $2`,
    [empId, today]
  );
  
  // Get client hub attendance
  const clientAttendance = await pool.query(
    `SELECT a.*, c.name as client_name, l.title as location_name
     FROM Attendance a
     LEFT JOIN Clients c ON a.client_id = c.id
     LEFT JOIN Locations l ON a.location_id = l.id
     WHERE a.emp_id = $1
     AND a.attendance_type = 'ClientHub'
     AND DATE(a.start_datetime) = $2
     ORDER BY a.start_datetime`,
    [empId, today]
  );
  
  res.json({
    success: true,
    parking: parkingAttendance.rows[0] || null,
    clientHubs: clientAttendance.rows,
    summary: {
      isPunchedIn: parkingAttendance.rows.length > 0 && 
                   parkingAttendance.rows[0].status === 'Active',
      isAtClientHub: clientAttendance.rows.some(a => a.status === 'Active'),
      totalClientVisits: clientAttendance.rows.length
    }
  });
});

/**
 * GET /api/reports/daily-journey
 * Get complete daily journey timeline
 */
router.get('/reports/daily-journey', authenticateToken, async (req, res) => {
  const empId = req.user.empId;
  const date = req.query.date || new Date().toISOString().split('T')[0];
  
  // Get all events for the day
  const timeline = await pool.query(`
    SELECT 
      'parking_in' as event_type,
      a.start_datetime as timestamp,
      'Parking Punch-In' as description,
      l.title as location,
      a.gps_in_lat as latitude,
      a.gps_in_lng as longitude
    FROM Attendance a
    LEFT JOIN Locations l ON a.location_id = l.id
    WHERE a.emp_id = $1 
    AND a.attendance_type = 'Parking'
    AND DATE(a.start_datetime) = $2
    
    UNION ALL
    
    SELECT 
      'deployment_start' as event_type,
      d.start_time as timestamp,
      CONCAT('Started Deployment #', d.id, ' - ', c.name) as description,
      v.reg_no as location,
      NULL as latitude,
      NULL as longitude
    FROM Deployments d
    JOIN Clients c ON d.client_id = c.id
    JOIN Vehicles v ON d.vehicle_id = v.id
    WHERE d.driver_id = $1
    AND DATE(d.date) = $2
    
    UNION ALL
    
    SELECT 
      'client_in' as event_type,
      a.start_datetime as timestamp,
      CONCAT('Arrived at ', c.name, ' Hub') as description,
      l.title as location,
      a.gps_in_lat as latitude,
      a.gps_in_lng as longitude
    FROM Attendance a
    JOIN Clients c ON a.client_id = c.id
    LEFT JOIN Locations l ON a.location_id = l.id
    WHERE a.emp_id = $1
    AND a.attendance_type = 'ClientHub'
    AND DATE(a.start_datetime) = $2
    
    UNION ALL
    
    SELECT 
      'client_out' as event_type,
      a.end_datetime as timestamp,
      CONCAT('Left ', c.name, ' Hub') as description,
      l.title as location,
      a.gps_out_lat as latitude,
      a.gps_out_lng as longitude
    FROM Attendance a
    JOIN Clients c ON a.client_id = c.id
    LEFT JOIN Locations l ON a.location_id = l.id
    WHERE a.emp_id = $1
    AND a.attendance_type = 'ClientHub'
    AND DATE(a.start_datetime) = $2
    AND a.end_datetime IS NOT NULL
    
    UNION ALL
    
    SELECT 
      'parking_out' as event_type,
      a.end_datetime as timestamp,
      'Parking Punch-Out' as description,
      l.title as location,
      a.gps_out_lat as latitude,
      a.gps_out_lng as longitude
    FROM Attendance a
    LEFT JOIN Locations l ON a.location_id = l.id
    WHERE a.emp_id = $1
    AND a.attendance_type = 'Parking'
    AND DATE(a.start_datetime) = $2
    AND a.end_datetime IS NOT NULL
    
    ORDER BY timestamp
  `, [empId, date]);
  
  res.json({
    success: true,
    date,
    timeline: timeline.rows
  });
});
```

---

## 📊 Reports & Analytics

### **New Report: Daily Journey Timeline**

```typescript
// Daily Journey Report Screen

<DailyJourneyScreen>
  <Header>
    <Title>Daily Journey Report</Title>
    <DatePicker value="Feb 10, 2026" />
  </Header>
  
  <SummaryCard>
    <Stat label="Total Work Hours" value="9h 00m" />
    <Stat label="Time at Clients" value="3h 30m" />
    <Stat label="Driving Time" value="3h 00m" />
    <Stat label="Deployments" value="2" />
  </SummaryCard>
  
  <Timeline>
    <TimelineItem type="parking_in" time="08:00 AM" completed>
      📍 Parking Punch-In
      <Location>AALI Parking Hub</Location>
      <GPS>28.7041° N, 77.1025° E</GPS>
    </TimelineItem>
    
    <TimelineItem type="deployment" time="08:20 AM" completed>
      🚀 Started Deployment #DEP-145
      <Client>Amazon Logistics</Client>
      <Vehicle>MH-01-AB-1234</Vehicle>
    </TimelineItem>
    
    <TimelineItem type="client_in" time="09:30 AM" completed>
      🏢 Arrived at Amazon Hub
      <Duration>Travel: 1h 10m</Duration>
      <GPS>28.5562° N, 77.1000° E</GPS>
    </TimelineItem>
    
    <TimelineItem type="client_out" time="11:00 AM" completed>
      🚪 Left Amazon Hub
      <Duration>At hub: 1h 30m</Duration>
    </TimelineItem>
    
    <TimelineItem type="client_in" time="14:00 PM" completed>
      🏢 Arrived at Flipkart Hub
      <Duration>Travel: 2h 30m (includes lunch)</Duration>
    </TimelineItem>
    
    <TimelineItem type="client_out" time="16:00 PM" completed>
      🚪 Left Flipkart Hub
      <Duration>At hub: 2h 00m</Duration>
    </TimelineItem>
    
    <TimelineItem type="parking_out" time="17:00 PM" completed>
      📍 Parking Punch-Out
      <Duration>Day complete: 9h 00m</Duration>
    </TimelineItem>
  </Timeline>
  
  <ExportButton>📄 Export PDF Report</ExportButton>
</DailyJourneyScreen>
```

---

## 🎨 UI/UX Enhancements

### **Smart Contextual Actions**

The app should intelligently show/hide actions based on current state:

```typescript
// Intelligent action button logic

function getAvailableActions(driverState) {
  const actions = [];
  
  // State 1: Not punched in at parking
  if (!driverState.parkingPunchIn) {
    actions.push({
      id: 'parking_punch_in',
      label: 'Start Work Day',
      icon: '📍',
      color: 'green',
      priority: 1,
      description: 'Punch in at parking hub'
    });
    return actions; // Only show this action
  }
  
  // State 2: Punched in but no active deployment
  if (!driverState.activeDeployment) {
    actions.push({
      id: 'scan_vehicle',
      label: 'Scan Vehicle QR',
      icon: '📷',
      color: 'blue',
      priority: 1,
      description: 'Start new deployment'
    });
    actions.push({
      id: 'view_deployments',
      label: 'My Deployments',
      icon: '📋',
      priority: 2
    });
  }
  
  // State 3: Active deployment, not at client yet
  if (driverState.activeDeployment && !driverState.atClientHub) {
    actions.push({
      id: 'client_punch_in',
      label: 'Arrived at Client',
      icon: '🏢',
      color: 'blue',
      priority: 1,
      pulse: true, // Highlight when near client hub
      description: 'Punch in at client origin hub'
    });
    actions.push({
      id: 'navigation',
      label: 'Navigate to Client',
      icon: '🗺️',
      priority: 2
    });
  }
  
  // State 4: At client hub
  if (driverState.atClientHub) {
    actions.push({
      id: 'client_punch_out',
      label: 'Leave Client Hub',
      icon: '🚪',
      color: 'orange',
      priority: 1,
      description: 'Punch out and start delivery'
    });
    actions.push({
      id: 'checklist',
      label: 'Loading Checklist',
      icon: '✓',
      priority: 2
    });
  }
  
  // Always available: View timeline
  actions.push({
    id: 'timeline',
    label: 'Today\'s Timeline',
    icon: '📊',
    priority: 3
  });
  
  // End of day: Punch out
  if (driverState.parkingPunchIn && 
      !driverState.activeDeployment && 
      !driverState.atClientHub) {
    actions.push({
      id: 'parking_punch_out',
      label: 'End Work Day',
      icon: '🏁',
      color: 'red',
      priority: 1,
      description: 'Punch out from parking'
    });
  }
  
  return actions.sort((a, b) => a.priority - b.priority);
}
```

---

## 🔔 Push Notifications & Reminders

### **Smart Reminders**

```javascript
// Automated reminders based on state

// Reminder 1: Haven't punched in parking
if (currentTime > '08:30 AM' && !parkingPunchIn) {
  sendNotification({
    title: '⏰ Parking Punch-In Reminder',
    body: 'Don\'t forget to punch in at the parking hub',
    priority: 'high'
  });
}

// Reminder 2: Near client hub but haven't punched in
if (distanceToClientHub < 200 && !clientHubPunchIn) {
  sendNotification({
    title: '🏢 Arrived at Client?',
    body: 'You\'re near Amazon Hub. Tap to punch in.',
    action: 'CLIENT_PUNCH_IN',
    priority: 'high'
  });
}

// Reminder 3: At client for too long
if (timeAtClientHub > 180) { // 3 hours
  sendNotification({
    title: '⚠️ Long Duration Alert',
    body: 'You\'ve been at client hub for 3+ hours',
    priority: 'normal'
  });
}

// Reminder 4: End of day reminder
if (currentTime > '17:00' && parkingPunchIn && !parkingPunchOut) {
  sendNotification({
    title: '🏁 End Work Day',
    body: 'Don\'t forget to punch out from parking',
    priority: 'normal'
  });
}
```

---

## 📈 Business Intelligence Benefits

### **New Insights from Dual Punch System**

**1. Client-Wise Performance:**
```sql
-- Average time spent at each client
SELECT 
  c.name as client_name,
  COUNT(*) as total_visits,
  AVG(EXTRACT(EPOCH FROM (end_datetime - start_datetime))/60) as avg_minutes,
  MIN(EXTRACT(EPOCH FROM (end_datetime - start_datetime))/60) as min_minutes,
  MAX(EXTRACT(EPOCH FROM (end_datetime - start_datetime))/60) as max_minutes
FROM Attendance a
JOIN Clients c ON a.client_id = c.id
WHERE a.attendance_type = 'ClientHub'
AND a.end_datetime IS NOT NULL
GROUP BY c.name
ORDER BY avg_minutes DESC;
```

**2. Driver Efficiency:**
```sql
-- Compare drivers' client hub times
SELECT 
  e.name as driver_name,
  COUNT(*) as deliveries,
  AVG(EXTRACT(EPOCH FROM (a.end_datetime - a.start_datetime))/60) as avg_loading_time,
  AVG(d.kilometers_driven) as avg_km_per_delivery
FROM Attendance a
JOIN Employees e ON a.emp_id = e.id
JOIN Deployments d ON a.deployment_id = d.id
WHERE a.attendance_type = 'ClientHub'
AND a.end_datetime IS NOT NULL
GROUP BY e.name
ORDER BY avg_loading_time;
```

**3. Time Distribution Analysis:**
```sql
-- Break down work day into segments
SELECT 
  e.name as driver_name,
  DATE(pa.start_datetime) as work_date,
  EXTRACT(EPOCH FROM (pa.end_datetime - pa.start_datetime))/3600 as total_work_hours,
  SUM(EXTRACT(EPOCH FROM (ca.end_datetime - ca.start_datetime))/3600) as hours_at_clients,
  (EXTRACT(EPOCH FROM (pa.end_datetime - pa.start_datetime))/3600) - 
    SUM(EXTRACT(EPOCH FROM (ca.end_datetime - ca.start_datetime))/3600) as hours_driving_other
FROM Attendance pa
JOIN Employees e ON pa.emp_id = e.id
LEFT JOIN Attendance ca ON ca.emp_id = pa.emp_id 
  AND DATE(ca.start_datetime) = DATE(pa.start_datetime)
  AND ca.attendance_type = 'ClientHub'
WHERE pa.attendance_type = 'Parking'
AND pa.end_datetime IS NOT NULL
GROUP BY e.name, work_date, pa.start_datetime, pa.end_datetime
ORDER BY work_date DESC;
```

---

## 🚀 Implementation Priority

### **Phase 1: Database & Backend (Week 1-2)**
- [ ] Modify Attendance table schema
- [ ] Create migration scripts
- [ ] Implement dual punch APIs
- [ ] Add validation and geofencing
- [ ] Test with Postman

### **Phase 2: Mobile App - Parking (Week 3)**
- [ ] Create Parking Attendance Screen
- [ ] Implement parking punch-in logic
- [ ] Add geofence validation
- [ ] Update dashboard to show parking status

### **Phase 3: Mobile App - Client Hub (Week 4)**
- [ ] Create Client Hub Punch Screen
- [ ] Integrate with deployment flow
- [ ] Implement client hub punch logic
- [ ] Add client location detection

### **Phase 4: Timeline & Reports (Week 5)**
- [ ] Create Daily Journey Timeline screen
- [ ] Implement timeline API
- [ ] Add export functionality
- [ ] Create analytics dashboard

### **Phase 5: Polish & Deploy (Week 6)**
- [ ] Add push notifications
- [ ] Implement smart reminders
- [ ] UI/UX refinements
- [ ] Testing and bug fixes
- [ ] Deployment

---

## 💰 Cost Impact

**Additional Monthly Costs:**
- Push Notifications (Firebase Cloud Messaging): **Free** for unlimited notifications
- Additional API calls: ~$0 (within existing plan)
- Additional database queries: ~$2/month (minimal increase)

**Total:** Same as before (~$44/month)

---

## 📱 Sample Flow - Complete Day

```
Driver App - Complete Day Flow
═══════════════════════════════════════════════════════════════

08:00 AM - PARKING PUNCH-IN
─────────────────────────────────────────
Driver arrives at AALI Parking Hub
Opens app → "Parking Attendance" screen
App detects location: Inside geofence ✓
Taps: 🟢 PUNCH IN (Start Work Day)
✅ Success: "Punched in at 08:00 AM"
Dashboard shows: "On Duty" badge

08:15 AM - SCAN VEHICLE QR
─────────────────────────────────────────
Dashboard → Quick Actions
Taps: 📷 Scan Vehicle QR
Camera opens, scans: MH-01-AB-1234
✅ Vehicle validated
Redirected to: Create Deployment screen

08:20 AM - CREATE DEPLOYMENT
─────────────────────────────────────────
Auto-filled: Vehicle, Driver, Team Lead
Selects: Client = Amazon Logistics
Selects: Date = Today, Time = Now
Taps: 🚀 Start Deployment
✅ Deployment #DEP-145 created
Status: "Active Deployment"

09:30 AM - CLIENT HUB PUNCH-IN
─────────────────────────────────────────
Driver reaches Amazon Origin Hub
App notification: "You're near Amazon Hub"
Opens app → "Client Hub Punch" screen
Shows active deployment details
App detects location: Near Amazon Hub ✓
Taps: 🏢 PUNCH IN AT CLIENT HUB
✅ Success: "Punched in at Amazon Hub"
Timer starts: "0h 00m at client"

11:00 AM - CLIENT HUB PUNCH-OUT
─────────────────────────────────────────
Loading completed
Taps: 🚪 PUNCH OUT FROM CLIENT HUB
✅ Success: "Duration: 1h 30m at Amazon"
Status: "In Transit"
Starts delivery route

14:00 PM - SECOND CLIENT (FLIPKART)
─────────────────────────────────────────
Same process: Punch in at Flipkart Hub
Duration: 2h 00m at Flipkart

17:00 PM - PARKING PUNCH-OUT
─────────────────────────────────────────
Returns to parking hub
Opens app → "Parking Attendance"
No active deployments ✓
Taps: 🔴 PUNCH OUT (End Work Day)
✅ Day Summary:
   Total Hours: 9h 00m
   Deployments: 2
   Time at Clients: 3h 30m
   KMs Driven: 127 km

═══════════════════════════════════════════════════════════════
```

---

## 🎯 Success Metrics

**Track these KPIs:**

1. **Parking Attendance Compliance**
   - Target: 95% drivers punch in/out daily
   - Measure: % of days with complete parking attendance

2. **Client Hub Tracking Compliance**
   - Target: 90% deployments with client hub punch data
   - Measure: % of deployments with complete client timing

3. **Average Loading Time by Client**
   - Track time spent at each client hub
   - Identify bottlenecks and optimize

4. **Driver Efficiency Score**
   - Compare drivers' loading/unloading times
   - Reward fast, efficient drivers

5. **GPS Accuracy**
   - Target: 95% punches within 50m accuracy
   - Ensure reliable location data

---

## 📞 Next Steps

### **Decision Required:**

1. **Approve Schema Changes?**
   - Review Attendance table modifications
   - Confirm migration plan

2. **UI/UX Approval?**
   - Review screen mockups
   - Suggest changes

3. **Implementation Timeline?**
   - Start immediately? (6 weeks)
   - Or wait for other features?

4. **Budget Confirmation?**
   - Same as original plan: $8-10K + $44/month
   - Or need revised estimate?

---

## 🎁 Bonus Features (Future Enhancements)

**Phase 2 Additions:**

1. **Photo Verification**
   - Take photo of loaded vehicle at client hub
   - Attach to client hub punch-out record

2. **Voice Notes**
   - Record voice notes about loading issues
   - Attach to attendance records

3. **Client Signature**
   - Digital signature on punch-out
   - Proof of vehicle handover

4. **Offline Mode**
   - Queue punch actions when offline
   - Sync when internet available

5. **Route Optimization**
   - Suggest optimal routes between clients
   - Estimate travel times

---

**Ready to implement? Let me know if you need:**
- Complete backend code repository
- React Native app starter code
- Database migration scripts
- API testing collection (Postman)
- Detailed UI mockups (Figma)

Or any clarifications on the dual punch-in system! 🚀
