# 📋 Vendor Management App - Complete Implementation Plan

**Project:** AALI Vendor Portal - Vehicle & Driver Deployment Management  
**Date:** February 10, 2026  
**Version:** 1.0  
**Purpose:** Enable vendors to manage their fleet, drivers, and deployments independently

---

## 🎯 Executive Summary

The Vendor App is a web-based portal that allows vendors to:
- Manage their own fleet of vehicles and drivers
- Create and track deployments to clients
- View deployment history and analytics
- Add new vehicles and drivers to their fleet
- Monitor monthly deployment metrics per driver and vehicle

---

## 📊 Database Schema Analysis

### Relevant Tables from schema.sql

#### 1. Vendors Table
```sql
CREATE TABLE Vendors (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    contact_person VARCHAR(100),
    contact_number VARCHAR(50),
    office_address VARCHAR(200)
);
```

#### 2. Vehicles Table (with vendor_id)
```sql
CREATE TABLE Vehicles (
    id SERIAL PRIMARY KEY,
    vin_id VARCHAR(50) UNIQUE NOT NULL,
    reg_no VARCHAR(20) UNIQUE NOT NULL,
    model_oem VARCHAR(50),
    ownership_mode vehicle_ownership_mode_enum DEFAULT 'Leased',
    status vehicle_status_enum DEFAULT 'Idle',
    length INT,
    finance_partner VARCHAR(100),
    insurance_renewal_date DATE,
    rc_renewal_date DATE,
    location_id INT,
    handler_emp_id INT,
    vendor_id INT,  -- KEY FIELD for vendor filtering
    FOREIGN KEY (vendor_id) REFERENCES Vendors(id)
);
```

#### 3. Employees Table (drivers)
```sql
CREATE TABLE Employees (
    id SERIAL PRIMARY KEY,
    emp_code VARCHAR(20),
    name VARCHAR(100) NOT NULL,
    contact VARCHAR(20),
    address TEXT,
    joining_date DATE,
    last_date DATE,
    status employee_status_enum DEFAULT 'New',
    employee_type employee_type_enum DEFAULT 'FullTime',
    designation VARCHAR(50),
    team_leader_id INT,
    manager_id INT,
    verification_status TEXT
);
```

**Note:** Need to add `vendor_id` to Employees table for vendor-driver association

#### 4. Deployments Table
```sql
CREATE TABLE Deployments (
    id SERIAL PRIMARY KEY,
    driver_id INT,
    vehicle_id INT,
    client_id INT,
    date DATE,
    kilometers_driven DECIMAL(10, 2),
    team_lead_id INT,
    deployment_type deployment_type_enum DEFAULT 'Regular',
    client_ref_id VARCHAR(50),
    comments TEXT,
    start_time TIMESTAMP,
    end_time TIMESTAMP
);
```

#### 5. Clients Table
```sql
CREATE TABLE Clients (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    contact_person VARCHAR(100),
    contact_number VARCHAR(50),
    office_address VARCHAR(200),
    location_id INT
);
```

---

## 🔧 Required Database Modifications

### Schema Update Required

```sql
-- Add vendor_id to Employees table for vendor-driver association
ALTER TABLE Employees 
ADD COLUMN vendor_id INT,
ADD CONSTRAINT fk_employee_vendor 
    FOREIGN KEY (vendor_id) REFERENCES Vendors(id);

-- Create index for faster vendor-based queries
CREATE INDEX idx_employees_vendor_id ON Employees(vendor_id);
CREATE INDEX idx_vehicles_vendor_id ON Vehicles(vendor_id);
CREATE INDEX idx_deployments_date ON Deployments(date);

-- Add vendor authentication table
CREATE TABLE VendorAuth (
    id SERIAL PRIMARY KEY,
    vendor_id INT UNIQUE NOT NULL,
    username VARCHAR(50) UNIQUE NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    last_login TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (vendor_id) REFERENCES Vendors(id)
);
```

---

## 🎨 UI/UX Design Specification

### Screen 1: Vendor Login
```
┌─────────────────────────────────┐
│                                 │
│         🏢 AALI Portal          │
│      Vendor Management          │
│                                 │
│  ┌───────────────────────────┐ │
│  │ Username                  │ │
│  │ [________________]        │ │
│  │                           │ │
│  │ Password                  │ │
│  │ [________________]        │ │
│  │                           │ │
│  │  [    Login    ]          │ │
│  └───────────────────────────┘ │
│                                 │
│     Forgot Password?            │
└─────────────────────────────────┘
```

### Screen 2: Vendor Dashboard
```
┌─────────────────────────────────────────────────────┐
│ Status Bar: 9:41 AM              📶 🔋 100%         │
├─────────────────────────────────────────────────────┤
│                                                     │
│  Welcome back,                                      │
│  ABC Transport Services                             │
│                                                     │
├─────────────────────────────────────────────────────┤
│ ┌──────────────┬──────────────┬──────────────┐    │
│ │   Total      │   Active     │   Idle       │    │
│ │   Vehicles   │   Deployed   │   Vehicles   │    │
│ │     24       │      18      │      6       │    │
│ └──────────────┴──────────────┴──────────────┘    │
│ ┌──────────────┬──────────────┬──────────────┐    │
│ │   Total      │   On Duty    │  Available   │    │
│ │   Drivers    │   Drivers    │   Drivers    │    │
│ │     32       │      18      │      14      │    │
│ └──────────────┴──────────────┴──────────────┘    │
├─────────────────────────────────────────────────────┤
│                                                     │
│  ⚡ Quick Actions                                   │
│                                                     │
│  ┌─────────────────────────────────────────────┐  │
│  │  📦 Create New Deployment                   │  │
│  │  Assign driver & vehicle to client         │  │
│  └─────────────────────────────────────────────┘  │
│                                                     │
│  ┌─────────────────────────────────────────────┐  │
│  │  🚗 Add New Vehicle                          │  │
│  │  Register vehicle to your fleet             │  │
│  └─────────────────────────────────────────────┘  │
│                                                     │
│  ┌─────────────────────────────────────────────┐  │
│  │  👤 Add New Driver                           │  │
│  │  Register driver to your team               │  │
│  └─────────────────────────────────────────────┘  │
│                                                     │
├─────────────────────────────────────────────────────┤
│  🏠 Home  │  📦 Deploy  │  📊 History  │  ⚙️ More  │
└─────────────────────────────────────────────────────┘
```

### Screen 3: Create Deployment
```
┌─────────────────────────────────────────────────────┐
│                 📦 Create Deployment                │
├─────────────────────────────────────────────────────┤
│                                                     │
│  Select Driver                                      │
│  ┌───────────────────────────────────────────┐    │
│  │ Rajesh Kumar (AALI01234) ▼               │    │
│  └───────────────────────────────────────────┘    │
│  Driver not in list? [+ Add New Driver]            │
│                                                     │
│  Select Vehicle                                     │
│  ┌───────────────────────────────────────────┐    │
│  │ AALI-EV-042 (Tata Ace EV) ▼              │    │
│  └───────────────────────────────────────────┘    │
│  Vehicle not in list? [+ Add New Vehicle]          │
│                                                     │
│  Select Client                                      │
│  ┌───────────────────────────────────────────┐    │
│  │ Amazon - Gurugram Hub ▼                   │    │
│  └───────────────────────────────────────────┘    │
│                                                     │
│  Deployment Type                                    │
│  ○ Regular    ○ Adhoc                              │
│                                                     │
│  Start Date & Time                                  │
│  ┌───────────────┬───────────────────────────┐    │
│  │  2026-02-10   │  09:00 AM                 │    │
│  └───────────────┴───────────────────────────┘    │
│                                                     │
│  Expected KM                                        │
│  ┌───────────────────────────────────────────┐    │
│  │  50                                        │    │
│  └───────────────────────────────────────────┘    │
│                                                     │
│  Comments                                           │
│  ┌───────────────────────────────────────────┐    │
│  │  Optional notes...                         │    │
│  └───────────────────────────────────────────┘    │
│                                                     │
│  ┌──────────────────┐  ┌──────────────────┐       │
│  │  Create & Start  │  │     Cancel       │       │
│  └──────────────────┘  └──────────────────┘       │
│                                                     │
└─────────────────────────────────────────────────────┘
```

### Screen 4: Add New Driver
```
┌─────────────────────────────────────────────────────┐
│                   👤 Add New Driver                 │
├─────────────────────────────────────────────────────┤
│                                                     │
│  Driver Name *                                      │
│  ┌───────────────────────────────────────────┐    │
│  │  Rajesh Kumar                              │    │
│  └───────────────────────────────────────────┘    │
│                                                     │
│  Employee Code                                      │
│  ┌───────────────────────────────────────────┐    │
│  │  VEND-ABC-001                              │    │
│  └───────────────────────────────────────────┘    │
│                                                     │
│  Contact Number *                                   │
│  ┌───────────────────────────────────────────┐    │
│  │  +91 9876543210                            │    │
│  └───────────────────────────────────────────┘    │
│                                                     │
│  Address                                            │
│  ┌───────────────────────────────────────────┐    │
│  │  123 Main Street, Delhi                    │    │
│  └───────────────────────────────────────────┘    │
│                                                     │
│  License Number *                                   │
│  ┌───────────────────────────────────────────┐    │
│  │  DL1234567890                              │    │
│  └───────────────────────────────────────────┘    │
│                                                     │
│  License Expiry Date *                              │
│  ┌───────────────────────────────────────────┐    │
│  │  2027-12-31                                │    │
│  └───────────────────────────────────────────┘    │
│                                                     │
│  Designation                                        │
│  ┌───────────────────────────────────────────┐    │
│  │  Driver ▼                                  │    │
│  └───────────────────────────────────────────┘    │
│                                                     │
│  ┌──────────────────┐  ┌──────────────────┐       │
│  │   Add Driver     │  │     Cancel       │       │
│  └──────────────────┘  └──────────────────┘       │
│                                                     │
└─────────────────────────────────────────────────────┘
```

### Screen 5: Add New Vehicle
```
┌─────────────────────────────────────────────────────┐
│                  🚗 Add New Vehicle                 │
├─────────────────────────────────────────────────────┤
│                                                     │
│  Vehicle Registration Number *                      │
│  ┌───────────────────────────────────────────┐    │
│  │  DL01AB1234                                │    │
│  └───────────────────────────────────────────┘    │
│                                                     │
│  VIN/Chassis Number *                               │
│  ┌───────────────────────────────────────────┐    │
│  │  VEND-ABC-VEH-001                          │    │
│  └───────────────────────────────────────────┘    │
│                                                     │
│  Model/OEM *                                        │
│  ┌───────────────────────────────────────────┐    │
│  │  Tata Ace EV ▼                             │    │
│  └───────────────────────────────────────────┘    │
│                                                     │
│  Ownership Mode                                     │
│  ┌───────────────────────────────────────────┐    │
│  │  VendorOperated ▼                          │    │
│  └───────────────────────────────────────────┘    │
│                                                     │
│  Vehicle Length (feet)                              │
│  ┌───────────────────────────────────────────┐    │
│  │  10                                        │    │
│  └───────────────────────────────────────────┘    │
│                                                     │
│  Insurance Renewal Date *                           │
│  ┌───────────────────────────────────────────┐    │
│  │  2026-12-31                                │    │
│  └───────────────────────────────────────────┘    │
│                                                     │
│  RC Renewal Date *                                  │
│  ┌───────────────────────────────────────────┐    │
│  │  2031-02-10                                │    │
│  └───────────────────────────────────────────┘    │
│                                                     │
│  Current Location                                   │
│  ┌───────────────────────────────────────────┐    │
│  │  AALI Parking Hub ▼                        │    │
│  └───────────────────────────────────────────┘    │
│                                                     │
│  ┌──────────────────┐  ┌──────────────────┐       │
│  │   Add Vehicle    │  │     Cancel       │       │
│  └──────────────────┘  └──────────────────┘       │
│                                                     │
└─────────────────────────────────────────────────────┘
```

### Screen 6: History - Deployments by Driver
```
┌─────────────────────────────────────────────────────┐
│              📊 Deployment History                  │
├─────────────────────────────────────────────────────┤
│  [By Driver] | By Vehicle                           │
│                                                     │
│  Filter: February 2026                              │
│  ┌───────────────────────────────────────────┐    │
│  │  February 2026 ▼                           │    │
│  └───────────────────────────────────────────┘    │
│                                                     │
│  ┌─────────────────────────────────────────────┐  │
│  │ Rajesh Kumar (AALI01234)                    │  │
│  │ Total Deployments: 22                       │  │
│  │ Total KM: 1,250 km                          │  │
│  │ Active Days: 20                             │  │
│  │ [View Details →]                            │  │
│  └─────────────────────────────────────────────┘  │
│                                                     │
│  ┌─────────────────────────────────────────────┐  │
│  │ Amit Singh (AALI01235)                      │  │
│  │ Total Deployments: 18                       │  │
│  │ Total KM: 980 km                            │  │
│  │ Active Days: 18                             │  │
│  │ [View Details →]                            │  │
│  └─────────────────────────────────────────────┘  │
│                                                     │
│  ┌─────────────────────────────────────────────┐  │
│  │ Suresh Verma (AALI01236)                    │  │
│  │ Total Deployments: 20                       │  │
│  │ Total KM: 1,100 km                          │  │
│  │ Active Days: 19                             │  │
│  │ [View Details →]                            │  │
│  └─────────────────────────────────────────────┘  │
│                                                     │
│  [Load More...]                                     │
│                                                     │
├─────────────────────────────────────────────────────┤
│  🏠 Home  │  📦 Deploy  │  📊 History  │  ⚙️ More  │
└─────────────────────────────────────────────────────┘
```

### Screen 7: History - Deployments by Vehicle
```
┌─────────────────────────────────────────────────────┐
│              📊 Deployment History                  │
├─────────────────────────────────────────────────────┤
│  By Driver | [By Vehicle]                           │
│                                                     │
│  Filter: February 2026                              │
│  ┌───────────────────────────────────────────┐    │
│  │  February 2026 ▼                           │    │
│  └───────────────────────────────────────────┘    │
│                                                     │
│  ┌─────────────────────────────────────────────┐  │
│  │ AALI-EV-042 (Tata Ace EV)                   │  │
│  │ Total Deployments: 25                       │  │
│  │ Total KM: 1,380 km                          │  │
│  │ Utilization: 83%                            │  │
│  │ [View Details →]                            │  │
│  └─────────────────────────────────────────────┘  │
│                                                     │
│  ┌─────────────────────────────────────────────┐  │
│  │ AALI-EV-043 (Mahindra Treo)                 │  │
│  │ Total Deployments: 20                       │  │
│  │ Total KM: 850 km                            │  │
│  │ Utilization: 67%                            │  │
│  │ [View Details →]                            │  │
│  └─────────────────────────────────────────────┘  │
│                                                     │
│  ┌─────────────────────────────────────────────┐  │
│  │ AALI-EV-044 (Tata Ace EV)                   │  │
│  │ Total Deployments: 22                       │  │
│  │ Total KM: 1,200 km                          │  │
│  │ Utilization: 73%                            │  │
│  │ [View Details →]                            │  │
│  └─────────────────────────────────────────────┘  │
│                                                     │
│  [Load More...]                                     │
│                                                     │
├─────────────────────────────────────────────────────┤
│  🏠 Home  │  📦 Deploy  │  📊 History  │  ⚙️ More  │
└─────────────────────────────────────────────────────┘
```

---

## 🔌 API Endpoints Specification

### 1. Authentication APIs

#### POST /api/vendor/login
**Purpose:** Authenticate vendor and create session

**Request Body:**
```json
{
  "username": "abc_transport",
  "password": "secure_password"
}
```

**Response (Success - 200):**
```json
{
  "success": true,
  "data": {
    "vendor_id": 1,
    "vendor_name": "ABC Transport Services",
    "contact_person": "Mr. Sharma",
    "token": "jwt_token_here",
    "session_expires_at": "2026-02-10T18:00:00Z"
  }
}
```

**Response (Failure - 401):**
```json
{
  "success": false,
  "error": "Invalid username or password"
}
```

#### POST /api/vendor/logout
**Purpose:** Destroy vendor session

**Headers:**
```
Authorization: Bearer jwt_token_here
```

**Response (200):**
```json
{
  "success": true,
  "message": "Logged out successfully"
}
```

---

### 2. Dashboard APIs

#### GET /api/vendor/{vendor_id}/dashboard
**Purpose:** Get dashboard statistics

**Headers:**
```
Authorization: Bearer jwt_token_here
```

**Response (200):**
```json
{
  "success": true,
  "data": {
    "vendor_id": 1,
    "vendor_name": "ABC Transport Services",
    "stats": {
      "total_vehicles": 24,
      "active_deployments": 18,
      "idle_vehicles": 6,
      "total_drivers": 32,
      "drivers_on_duty": 18,
      "available_drivers": 14
    },
    "recent_deployments": [
      {
        "id": 101,
        "driver_name": "Rajesh Kumar",
        "vehicle_reg": "AALI-EV-042",
        "client_name": "Amazon",
        "start_time": "2026-02-10T09:00:00Z",
        "status": "active"
      }
    ],
    "alerts": [
      {
        "type": "insurance_expiry",
        "message": "Vehicle AALI-EV-043 insurance expires in 15 days",
        "priority": "high"
      }
    ]
  }
}
```

---

### 3. Vehicle Management APIs

#### GET /api/vendor/{vendor_id}/vehicles
**Purpose:** Get all vehicles belonging to vendor

**Headers:**
```
Authorization: Bearer jwt_token_here
```

**Query Parameters:**
- `status` (optional): Filter by status (Idle, Running, BreakDown)
- `page` (optional): Page number for pagination
- `limit` (optional): Results per page

**Response (200):**
```json
{
  "success": true,
  "data": {
    "total_count": 24,
    "page": 1,
    "limit": 10,
    "vehicles": [
      {
        "id": 42,
        "vin_id": "VEND-ABC-VEH-001",
        "reg_no": "AALI-EV-042",
        "model_oem": "Tata Ace EV",
        "status": "Running",
        "ownership_mode": "VendorOperated",
        "current_location": {
          "id": 5,
          "title": "Amazon Gurugram Hub"
        },
        "handler_driver": {
          "id": 123,
          "name": "Rajesh Kumar",
          "contact": "+91 9876543210"
        },
        "insurance_renewal_date": "2026-12-31",
        "rc_renewal_date": "2031-02-10"
      }
    ]
  }
}
```

#### POST /api/vendor/{vendor_id}/vehicles
**Purpose:** Add new vehicle to vendor fleet

**Headers:**
```
Authorization: Bearer jwt_token_here
```

**Request Body:**
```json
{
  "vin_id": "VEND-ABC-VEH-025",
  "reg_no": "DL01AB1234",
  "model_oem": "Tata Ace EV",
  "ownership_mode": "VendorOperated",
  "length": 10,
  "insurance_renewal_date": "2026-12-31",
  "rc_renewal_date": "2031-02-10",
  "location_id": 1,
  "handler_emp_id": null
}
```

**Response (Success - 201):**
```json
{
  "success": true,
  "data": {
    "vehicle_id": 67,
    "message": "Vehicle added successfully"
  }
}
```

**Response (Failure - 400):**
```json
{
  "success": false,
  "error": "Vehicle with registration number DL01AB1234 already exists"
}
```

#### GET /api/vendor/{vendor_id}/vehicles/{vehicle_id}
**Purpose:** Get detailed information about specific vehicle

**Response (200):**
```json
{
  "success": true,
  "data": {
    "id": 42,
    "vin_id": "VEND-ABC-VEH-001",
    "reg_no": "AALI-EV-042",
    "model_oem": "Tata Ace EV",
    "status": "Running",
    "deployment_history_summary": {
      "total_deployments": 150,
      "total_km": 8500,
      "avg_km_per_deployment": 56.67,
      "last_deployment": "2026-02-10T09:00:00Z"
    }
  }
}
```

---

### 4. Driver Management APIs

#### GET /api/vendor/{vendor_id}/drivers
**Purpose:** Get all drivers associated with vendor

**Headers:**
```
Authorization: Bearer jwt_token_here
```

**Query Parameters:**
- `status` (optional): Filter by status (Active, Inactive, etc.)
- `page` (optional): Page number
- `limit` (optional): Results per page

**Response (200):**
```json
{
  "success": true,
  "data": {
    "total_count": 32,
    "page": 1,
    "limit": 10,
    "drivers": [
      {
        "id": 123,
        "emp_code": "VEND-ABC-DRV-001",
        "name": "Rajesh Kumar",
        "contact": "+91 9876543210",
        "designation": "Driver",
        "status": "Active",
        "joining_date": "2024-06-15",
        "current_deployment": {
          "deployment_id": 501,
          "vehicle_reg": "AALI-EV-042",
          "client_name": "Amazon",
          "status": "active"
        }
      }
    ]
  }
}
```

#### POST /api/vendor/{vendor_id}/drivers
**Purpose:** Add new driver to vendor team

**Headers:**
```
Authorization: Bearer jwt_token_here
```

**Request Body:**
```json
{
  "emp_code": "VEND-ABC-DRV-032",
  "name": "Vikram Sharma",
  "contact": "+91 8765432109",
  "address": "456 Park Street, Delhi",
  "designation": "Driver",
  "license_number": "DL9876543210",
  "license_expiry": "2027-12-31",
  "employee_type": "Contract"
}
```

**Response (Success - 201):**
```json
{
  "success": true,
  "data": {
    "driver_id": 156,
    "message": "Driver added successfully"
  }
}
```

**Response (Failure - 400):**
```json
{
  "success": false,
  "error": "Driver with employee code VEND-ABC-DRV-032 already exists"
}
```

---

### 5. Deployment Management APIs

#### POST /api/vendor/{vendor_id}/deployments
**Purpose:** Create new deployment

**Headers:**
```
Authorization: Bearer jwt_token_here
```

**Request Body:**
```json
{
  "driver_id": 123,
  "vehicle_id": 42,
  "client_id": 5,
  "deployment_type": "Regular",
  "start_time": "2026-02-10T09:00:00Z",
  "expected_km": 50,
  "comments": "Regular delivery to Amazon warehouse"
}
```

**Response (Success - 201):**
```json
{
  "success": true,
  "data": {
    "deployment_id": 502,
    "message": "Deployment created successfully",
    "deployment": {
      "id": 502,
      "driver": {
        "id": 123,
        "name": "Rajesh Kumar"
      },
      "vehicle": {
        "id": 42,
        "reg_no": "AALI-EV-042"
      },
      "client": {
        "id": 5,
        "name": "Amazon",
        "location": "Gurugram Hub"
      },
      "start_time": "2026-02-10T09:00:00Z",
      "status": "active"
    }
  }
}
```

**Response (Failure - 400):**
```json
{
  "success": false,
  "error": "Driver is already deployed on another vehicle",
  "details": {
    "existing_deployment_id": 501,
    "existing_vehicle_reg": "AALI-EV-041"
  }
}
```

**Validation Rules:**
1. Driver must not have an active deployment
2. Vehicle must not have an active deployment
3. Driver must belong to the vendor
4. Vehicle must belong to the vendor
5. Client must exist in system
6. Start time must be current or future

#### GET /api/vendor/{vendor_id}/deployments
**Purpose:** Get all deployments for vendor

**Query Parameters:**
- `status` (optional): active, completed
- `date_from` (optional): Filter from date (YYYY-MM-DD)
- `date_to` (optional): Filter to date (YYYY-MM-DD)
- `driver_id` (optional): Filter by driver
- `vehicle_id` (optional): Filter by vehicle
- `page`, `limit`: Pagination

**Response (200):**
```json
{
  "success": true,
  "data": {
    "total_count": 250,
    "page": 1,
    "limit": 20,
    "deployments": [
      {
        "id": 502,
        "driver": {
          "id": 123,
          "name": "Rajesh Kumar",
          "emp_code": "VEND-ABC-DRV-001"
        },
        "vehicle": {
          "id": 42,
          "reg_no": "AALI-EV-042",
          "model": "Tata Ace EV"
        },
        "client": {
          "id": 5,
          "name": "Amazon",
          "location": "Gurugram Hub"
        },
        "date": "2026-02-10",
        "start_time": "2026-02-10T09:00:00Z",
        "end_time": null,
        "kilometers_driven": null,
        "status": "active",
        "deployment_type": "Regular"
      }
    ]
  }
}
```

#### PUT /api/vendor/{vendor_id}/deployments/{deployment_id}/complete
**Purpose:** Mark deployment as complete

**Request Body:**
```json
{
  "end_time": "2026-02-10T17:00:00Z",
  "kilometers_driven": 52.5,
  "comments": "Delivery completed successfully"
}
```

**Response (200):**
```json
{
  "success": true,
  "data": {
    "deployment_id": 502,
    "status": "completed",
    "message": "Deployment completed successfully"
  }
}
```

---

### 6. History & Analytics APIs

#### GET /api/vendor/{vendor_id}/analytics/drivers
**Purpose:** Get deployment analytics by driver for current month

**Headers:**
```
Authorization: Bearer jwt_token_here
```

**Query Parameters:**
- `month` (optional): YYYY-MM (default: current month)
- `year` (optional): YYYY (default: current year)

**Response (200):**
```json
{
  "success": true,
  "data": {
    "period": "February 2026",
    "month": 2,
    "year": 2026,
    "drivers": [
      {
        "driver_id": 123,
        "driver_name": "Rajesh Kumar",
        "emp_code": "VEND-ABC-DRV-001",
        "total_deployments": 22,
        "total_km": 1250.5,
        "avg_km_per_deployment": 56.84,
        "active_days": 20,
        "total_hours": 176.5,
        "clients_served": [
          {
            "client_name": "Amazon",
            "deployment_count": 12
          },
          {
            "client_name": "Flipkart",
            "deployment_count": 10
          }
        ],
        "performance_rating": "Excellent"
      },
      {
        "driver_id": 124,
        "driver_name": "Amit Singh",
        "emp_code": "VEND-ABC-DRV-002",
        "total_deployments": 18,
        "total_km": 980.0,
        "avg_km_per_deployment": 54.44,
        "active_days": 18,
        "total_hours": 144.0,
        "clients_served": [
          {
            "client_name": "Amazon",
            "deployment_count": 10
          },
          {
            "client_name": "BigBasket",
            "deployment_count": 8
          }
        ],
        "performance_rating": "Good"
      }
    ],
    "summary": {
      "total_drivers_active": 18,
      "total_deployments": 360,
      "total_km": 20450.5,
      "avg_deployments_per_driver": 20
    }
  }
}
```

#### GET /api/vendor/{vendor_id}/analytics/vehicles
**Purpose:** Get deployment analytics by vehicle for current month

**Query Parameters:**
- `month` (optional): YYYY-MM
- `year` (optional): YYYY

**Response (200):**
```json
{
  "success": true,
  "data": {
    "period": "February 2026",
    "month": 2,
    "year": 2026,
    "vehicles": [
      {
        "vehicle_id": 42,
        "reg_no": "AALI-EV-042",
        "model": "Tata Ace EV",
        "total_deployments": 25,
        "total_km": 1380.0,
        "avg_km_per_deployment": 55.2,
        "utilization_percentage": 83.3,
        "active_days": 25,
        "total_hours": 200.0,
        "drivers_used": [
          {
            "driver_name": "Rajesh Kumar",
            "deployment_count": 15
          },
          {
            "driver_name": "Amit Singh",
            "deployment_count": 10
          }
        ],
        "maintenance_required": false
      },
      {
        "vehicle_id": 43,
        "reg_no": "AALI-EV-043",
        "model": "Mahindra Treo",
        "total_deployments": 20,
        "total_km": 850.0,
        "avg_km_per_deployment": 42.5,
        "utilization_percentage": 66.7,
        "active_days": 20,
        "total_hours": 160.0,
        "drivers_used": [
          {
            "driver_name": "Suresh Verma",
            "deployment_count": 20
          }
        ],
        "maintenance_required": false
      }
    ],
    "summary": {
      "total_vehicles_active": 18,
      "total_deployments": 360,
      "total_km": 20450.5,
      "avg_utilization": 75.5
    }
  }
}
```

#### GET /api/vendor/{vendor_id}/analytics/deployment-details
**Purpose:** Get detailed list of deployments for specific driver or vehicle

**Query Parameters:**
- `driver_id` (optional): Filter by driver
- `vehicle_id` (optional): Filter by vehicle
- `month`: YYYY-MM
- `year`: YYYY

**Response (200):**
```json
{
  "success": true,
  "data": {
    "filter": {
      "driver_id": 123,
      "driver_name": "Rajesh Kumar",
      "period": "February 2026"
    },
    "deployments": [
      {
        "deployment_id": 501,
        "date": "2026-02-10",
        "vehicle_reg": "AALI-EV-042",
        "client_name": "Amazon",
        "client_location": "Gurugram Hub",
        "start_time": "09:00:00",
        "end_time": "17:00:00",
        "kilometers_driven": 55.5,
        "hours": 8.0,
        "deployment_type": "Regular"
      },
      {
        "deployment_id": 495,
        "date": "2026-02-09",
        "vehicle_reg": "AALI-EV-042",
        "client_name": "Flipkart",
        "client_location": "Manesar Hub",
        "start_time": "08:30:00",
        "end_time": "16:30:00",
        "kilometers_driven": 62.0,
        "hours": 8.0,
        "deployment_type": "Regular"
      }
    ],
    "summary": {
      "total_deployments": 22,
      "total_km": 1250.5,
      "total_hours": 176.5,
      "avg_km_per_day": 62.53
    }
  }
}
```

---

### 7. Master Data APIs

#### GET /api/clients
**Purpose:** Get list of all clients (for deployment dropdown)

**Response (200):**
```json
{
  "success": true,
  "data": {
    "clients": [
      {
        "id": 1,
        "name": "Amazon",
        "location": {
          "id": 5,
          "title": "Gurugram Hub",
          "address": "Sector 18, Gurugram"
        }
      },
      {
        "id": 2,
        "name": "Flipkart",
        "location": {
          "id": 6,
          "title": "Manesar Hub",
          "address": "IMT Manesar"
        }
      }
    ]
  }
}
```

#### GET /api/locations
**Purpose:** Get list of all locations (for vehicle/deployment)

**Response (200):**
```json
{
  "success": true,
  "data": {
    "locations": [
      {
        "id": 1,
        "title": "AALI Parking Hub",
        "location_type": "Parking",
        "address": "Sector 10, Delhi",
        "pincode": "110001"
      },
      {
        "id": 5,
        "title": "Amazon Gurugram Hub",
        "location_type": "DestinationHub",
        "address": "Sector 18, Gurugram",
        "pincode": "122001"
      }
    ]
  }
}
```

#### GET /api/designations
**Purpose:** Get list of designations (for driver form)

**Response (200):**
```json
{
  "success": true,
  "data": {
    "designations": [
      {
        "id": 1,
        "name": "Driver",
        "description": "Vehicle driver"
      },
      {
        "id": 5,
        "name": "Supervisor",
        "description": "Team supervisor"
      }
    ]
  }
}
```

---

## 🔐 Security & Authorization

### Authentication Flow
1. Vendor logs in with username/password
2. Server validates credentials against VendorAuth table
3. Server generates JWT token with vendor_id embedded
4. Token expires after 8 hours
5. All subsequent API calls require Authorization header

### Authorization Rules
1. Vendor can only view/manage their own vehicles (WHERE vendor_id = {vendor_id})
2. Vendor can only view/manage their own drivers (WHERE vendor_id = {vendor_id})
3. Vendor can only create deployments with their own vehicles and drivers
4. Vendor can view all clients and locations (read-only)
5. Vendor cannot modify other vendors' data

### API Security Checklist
- ✅ All endpoints require JWT authentication
- ✅ Vendor_id extracted from JWT token
- ✅ All queries filtered by vendor_id
- ✅ Input validation on all POST/PUT requests
- ✅ SQL injection prevention (parameterized queries)
- ✅ Rate limiting on authentication endpoints
- ✅ HTTPS required in production

---

## 📱 Frontend Technology Stack

### Recommended Stack
```
Framework: React.js or Vue.js
UI Library: Material-UI or Ant Design
State Management: Redux or Vuex
HTTP Client: Axios
Charts: Chart.js or Recharts
Form Validation: Formik + Yup
Date Picker: react-datepicker
Authentication: JWT stored in localStorage
```

### Alternative: Mobile App
```
Framework: React Native
UI Library: React Native Paper
Navigation: React Navigation
State: Redux Toolkit
API: Axios
Storage: AsyncStorage
```

### Simple HTML Demo (Like current demo)
- Pure HTML/CSS/JavaScript
- No build process required
- Mock API with JSON data
- localStorage for session
- Fetch API for HTTP calls

---

## 🗂️ Frontend State Management

### Application State Structure
```javascript
{
  auth: {
    isAuthenticated: boolean,
    vendorId: number,
    vendorName: string,
    token: string,
    expiresAt: timestamp
  },
  dashboard: {
    stats: {
      totalVehicles: number,
      activeDeployments: number,
      idleVehicles: number,
      totalDrivers: number,
      driversOnDuty: number,
      availableDrivers: number
    },
    recentDeployments: [],
    alerts: []
  },
  vehicles: {
    list: [],
    selected: null,
    filters: {
      status: string,
      searchQuery: string
    },
    pagination: {
      page: number,
      limit: number,
      total: number
    }
  },
  drivers: {
    list: [],
    selected: null,
    filters: {
      status: string,
      searchQuery: string
    },
    pagination: {
      page: number,
      limit: number,
      total: number
    }
  },
  deployments: {
    list: [],
    creating: false,
    form: {
      driverId: null,
      vehicleId: null,
      clientId: null,
      deploymentType: 'Regular',
      startTime: null,
      expectedKm: null,
      comments: ''
    }
  },
  history: {
    viewMode: 'driver', // 'driver' or 'vehicle'
    month: string,
    year: number,
    driverAnalytics: [],
    vehicleAnalytics: [],
    selectedItem: null,
    detailedDeployments: []
  },
  masterData: {
    clients: [],
    locations: [],
    designations: []
  },
  ui: {
    loading: boolean,
    error: string,
    successMessage: string
  }
}
```

---

## 🚀 Implementation Phases

### Phase 1: Database Setup (Week 1)
- [ ] Add vendor_id column to Employees table
- [ ] Create VendorAuth table
- [ ] Create indexes for performance
- [ ] Insert sample vendor data
- [ ] Create vendor users with hashed passwords
- [ ] Test database queries

### Phase 2: Backend API Development (Week 2-4)
- [ ] Setup Node.js + Express project
- [ ] Implement authentication endpoints
- [ ] Implement dashboard API
- [ ] Implement vehicle CRUD APIs
- [ ] Implement driver CRUD APIs
- [ ] Implement deployment APIs
- [ ] Implement history/analytics APIs
- [ ] Add input validation middleware
- [ ] Add authorization middleware
- [ ] Write API tests
- [ ] Create API documentation (Swagger/Postman)

### Phase 3: Frontend Development (Week 5-7)
- [ ] Setup React/Vue project
- [ ] Implement login screen
- [ ] Implement dashboard screen
- [ ] Implement vehicle management screens
- [ ] Implement driver management screens
- [ ] Implement deployment creation flow
- [ ] Implement history screens
- [ ] Add form validations
- [ ] Add error handling
- [ ] Add loading states
- [ ] Responsive design implementation

### Phase 4: Testing & Bug Fixes (Week 8)
- [ ] Unit testing (backend)
- [ ] Integration testing (API)
- [ ] UI testing (frontend)
- [ ] Cross-browser testing
- [ ] Mobile responsiveness testing
- [ ] Performance testing
- [ ] Security testing
- [ ] Bug fixes

### Phase 5: Deployment & Training (Week 9)
- [ ] Setup production environment
- [ ] Deploy backend API
- [ ] Deploy frontend application
- [ ] Configure domain and SSL
- [ ] Create user documentation
- [ ] Conduct vendor training
- [ ] Go live
- [ ] Monitor and support

---

## 🎨 HTML Demo Implementation (Quick Start)

### File Structure
```
vendor-app-demo/
├── index.html           (Login screen)
├── dashboard.html       (Dashboard with stats)
├── deployments.html     (Create deployment)
├── add-driver.html      (Add new driver)
├── add-vehicle.html     (Add new vehicle)
├── history-drivers.html (Driver analytics)
├── history-vehicles.html (Vehicle analytics)
├── css/
│   └── styles.css       (Shared styles)
├── js/
│   ├── auth.js          (Authentication)
│   ├── api.js           (API calls - mocked)
│   └── utils.js         (Helper functions)
└── data/
    └── mock-data.js     (Sample data)
```

### Mock Data Structure
```javascript
// data/mock-data.js
const mockData = {
  vendor: {
    id: 1,
    name: "ABC Transport Services",
    username: "abc_transport"
  },
  vehicles: [
    {
      id: 42,
      vin_id: "VEND-ABC-VEH-001",
      reg_no: "AALI-EV-042",
      model_oem: "Tata Ace EV",
      status: "Running",
      vendor_id: 1
    },
    {
      id: 43,
      vin_id: "VEND-ABC-VEH-002",
      reg_no: "AALI-EV-043",
      model_oem: "Mahindra Treo",
      status: "Idle",
      vendor_id: 1
    }
  ],
  drivers: [
    {
      id: 123,
      emp_code: "VEND-ABC-DRV-001",
      name: "Rajesh Kumar",
      contact: "+91 9876543210",
      designation: "Driver",
      status: "Active",
      vendor_id: 1
    },
    {
      id: 124,
      emp_code: "VEND-ABC-DRV-002",
      name: "Amit Singh",
      contact: "+91 8765432109",
      designation: "Driver",
      status: "Active",
      vendor_id: 1
    }
  ],
  clients: [
    {
      id: 1,
      name: "Amazon",
      location: "Gurugram Hub"
    },
    {
      id: 2,
      name: "Flipkart",
      location: "Manesar Hub"
    }
  ],
  deployments: []
};
```

### Key JavaScript Functions
```javascript
// js/auth.js
function login(username, password) {
  // Mock authentication
  if (username === "abc_transport" && password === "password123") {
    const session = {
      vendorId: 1,
      vendorName: "ABC Transport Services",
      token: "mock_jwt_token",
      expiresAt: Date.now() + (8 * 60 * 60 * 1000)
    };
    localStorage.setItem('vendorSession', JSON.stringify(session));
    return true;
  }
  return false;
}

function isAuthenticated() {
  const session = JSON.parse(localStorage.getItem('vendorSession'));
  if (!session) return false;
  if (Date.now() > session.expiresAt) {
    logout();
    return false;
  }
  return true;
}

function logout() {
  localStorage.removeItem('vendorSession');
  window.location.href = 'index.html';
}

// js/api.js
function getVendorDashboard() {
  // Mock API call
  return {
    stats: {
      totalVehicles: mockData.vehicles.length,
      activeDeployments: mockData.deployments.filter(d => !d.end_time).length,
      idleVehicles: mockData.vehicles.filter(v => v.status === 'Idle').length,
      totalDrivers: mockData.drivers.length,
      driversOnDuty: mockData.deployments.filter(d => !d.end_time).length,
      availableDrivers: mockData.drivers.length - mockData.deployments.filter(d => !d.end_time).length
    }
  };
}

function createDeployment(data) {
  // Validation
  const driver = mockData.drivers.find(d => d.id === parseInt(data.driverId));
  const vehicle = mockData.vehicles.find(v => v.id === parseInt(data.vehicleId));
  const client = mockData.clients.find(c => c.id === parseInt(data.clientId));
  
  if (!driver || !vehicle || !client) {
    return { success: false, error: "Invalid data" };
  }
  
  // Check if driver/vehicle already deployed
  const existingDeployment = mockData.deployments.find(d => 
    !d.end_time && (d.driver_id === data.driverId || d.vehicle_id === data.vehicleId)
  );
  
  if (existingDeployment) {
    return { success: false, error: "Driver or vehicle already deployed" };
  }
  
  // Create deployment
  const deployment = {
    id: mockData.deployments.length + 1,
    driver_id: data.driverId,
    vehicle_id: data.vehicleId,
    client_id: data.clientId,
    start_time: data.startTime,
    end_time: null,
    kilometers_driven: null,
    deployment_type: data.deploymentType,
    comments: data.comments
  };
  
  mockData.deployments.push(deployment);
  return { success: true, data: deployment };
}
```

---

## 📊 Analytics & Reporting

### Monthly Reports
1. **Driver Performance Report**
   - Total deployments per driver
   - Total kilometers per driver
   - Average KM per deployment
   - Active days count
   - Clients served
   - Performance rating

2. **Vehicle Utilization Report**
   - Total deployments per vehicle
   - Total kilometers per vehicle
   - Utilization percentage
   - Maintenance alerts
   - Downtime tracking

3. **Client-wise Report**
   - Deployments per client
   - Total hours served
   - Total kilometers
   - Revenue tracking (if applicable)

### Dashboard KPIs
- Total fleet size
- Active deployments (real-time)
- Idle vehicles
- Driver availability
- Monthly deployment trend
- KM driven trend
- Utilization rate

---

## 🔔 Notifications & Alerts

### Alert Types
1. **Vehicle Maintenance**
   - Insurance expiry (30, 15, 7 days before)
   - RC renewal reminder
   - Service due alerts

2. **Driver**
   - License expiry reminder
   - Long deployment hours alert
   - Absence tracking

3. **Deployment**
   - Deployment creation confirmation
   - Deployment completion notification
   - Delayed return alert

4. **System**
   - Login notifications
   - Data changes audit
   - Unauthorized access attempts

---

## ⚠️ Error Handling

### Frontend Error Messages
```javascript
const errorMessages = {
  'AUTH_FAILED': 'Invalid username or password',
  'SESSION_EXPIRED': 'Your session has expired. Please login again.',
  'DRIVER_ALREADY_DEPLOYED': 'This driver is already on an active deployment',
  'VEHICLE_ALREADY_DEPLOYED': 'This vehicle is already deployed',
  'INVALID_DATE': 'Please select a valid date and time',
  'NETWORK_ERROR': 'Network error. Please check your connection.',
  'SERVER_ERROR': 'Server error. Please try again later.',
  'DUPLICATE_VEHICLE': 'Vehicle with this registration number already exists',
  'DUPLICATE_DRIVER': 'Driver with this employee code already exists'
};
```

### Backend Error Response Format
```json
{
  "success": false,
  "error": "DRIVER_ALREADY_DEPLOYED",
  "message": "This driver is already on an active deployment",
  "details": {
    "deployment_id": 501,
    "vehicle_reg": "AALI-EV-041",
    "client_name": "Amazon"
  }
}
```

---

## 🧪 Testing Scenarios

### Authentication Tests
- [x] Valid login
- [x] Invalid username
- [x] Invalid password
- [x] Session expiry handling
- [x] Logout functionality

### Deployment Creation Tests
- [x] Valid deployment creation
- [x] Driver already deployed
- [x] Vehicle already deployed
- [x] Driver doesn't belong to vendor
- [x] Vehicle doesn't belong to vendor
- [x] Invalid client selection
- [x] Past date selection
- [x] Required field validation

### History Tests
- [x] Monthly filter works
- [x] Driver-wise analytics correct
- [x] Vehicle-wise analytics correct
- [x] Pagination works
- [x] Empty state handling

### Vehicle/Driver Addition Tests
- [x] Valid vehicle addition
- [x] Duplicate registration number
- [x] Required field validation
- [x] Valid driver addition
- [x] Duplicate employee code
- [x] Phone number validation
- [x] Date validation

---

## 📝 Additional Features (Future Enhancements)

### Phase 2 Features
1. **Real-time GPS Tracking**
   - Live vehicle location on map
   - Route history
   - Geofencing alerts

2. **Financial Management**
   - Invoice generation
   - Payment tracking
   - Expense management
   - Revenue reports

3. **Advanced Analytics**
   - Predictive maintenance
   - Route optimization
   - Fuel/battery consumption tracking
   - Driver performance scoring

4. **Mobile App**
   - Vendor mobile app (iOS/Android)
   - Push notifications
   - Offline capability
   - Photo upload (vehicle inspection)

5. **Integration**
   - SMS notifications
   - Email notifications
   - WhatsApp integration
   - Third-party API integration

---

## 📚 Documentation Requirements

### User Manual
1. Login guide
2. Dashboard overview
3. Creating deployments
4. Adding vehicles and drivers
5. Viewing history reports
6. Understanding analytics
7. Troubleshooting

### API Documentation
1. Authentication flow
2. Endpoint specifications
3. Request/response examples
4. Error codes reference
5. Rate limiting guidelines
6. Best practices

### Technical Documentation
1. Architecture overview
2. Database schema
3. Deployment guide
4. Configuration guide
5. Security guidelines
6. Backup procedures

---

## ✅ Launch Checklist

### Pre-Launch
- [ ] Database schema updated and tested
- [ ] All API endpoints implemented and tested
- [ ] Frontend fully functional
- [ ] Security audit completed
- [ ] Performance testing passed
- [ ] User acceptance testing completed
- [ ] Documentation completed
- [ ] Training materials prepared

### Launch Day
- [ ] Backup created
- [ ] Deploy to production
- [ ] Verify all integrations
- [ ] Create initial vendor accounts
- [ ] Conduct vendor training
- [ ] Monitor system closely

### Post-Launch
- [ ] Collect user feedback
- [ ] Monitor error logs
- [ ] Track usage metrics
- [ ] Address critical bugs immediately
- [ ] Plan Phase 2 features

---

## 💰 Estimated Budget

### Development Costs (9 weeks)
- Backend Developer: $3,000 - $4,000
- Frontend Developer: $3,000 - $4,000
- UI/UX Designer: $1,000 - $1,500
- Testing & QA: $1,000 - $1,500
- Project Management: $1,000

**Total Development: $9,000 - $12,000**

### Infrastructure Costs (Monthly)
- Cloud hosting (AWS/Azure): $100 - $200
- Database (PostgreSQL): $50 - $100
- Domain & SSL: $10
- Backup storage: $20

**Total Monthly: $180 - $330**

---

## 📞 Support & Maintenance

### Support Levels
1. **Critical Issues** - Response within 2 hours
2. **High Priority** - Response within 8 hours
3. **Medium Priority** - Response within 24 hours
4. **Low Priority** - Response within 48 hours

### Maintenance Schedule
- **Daily**: Automated backups
- **Weekly**: Performance monitoring
- **Monthly**: Security updates
- **Quarterly**: Feature updates

---

## 🎉 Success Metrics

### KPIs to Track
1. Vendor adoption rate
2. Daily active vendors
3. Deployments created per day
4. Average response time
5. User satisfaction score
6. System uptime percentage
7. Error rate
8. Feature usage statistics

### Target Metrics (3 months)
- 90% vendor adoption
- 95% system uptime
- < 2 second average page load
- < 1% error rate
- 80%+ user satisfaction

---

## 📋 Summary

This comprehensive plan provides a complete roadmap for building the Vendor Management App. The app will enable vendors to:

✅ Independently manage their fleet and drivers  
✅ Create and track deployments  
✅ View detailed analytics and history  
✅ Add new vehicles and drivers on-the-fly  
✅ Monitor monthly performance metrics  

The plan includes detailed UI/UX mockups, API specifications, database modifications, security considerations, testing scenarios, and implementation phases. The estimated timeline is 9 weeks with a budget of $9,000-$12,000 for development.

Next steps:
1. Review and approve this plan
2. Setup development environment
3. Create database migrations
4. Start Phase 1 implementation

---

**Document Status:** ✅ Complete - Ready for Review  
**Last Updated:** February 10, 2026  
**Version:** 1.0
