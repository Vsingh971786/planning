# Excel Files Generation Plan for Database Schema
## 2-Month Mock Data (December 2025 - January 2026)

---

## Overview

Generate 8 Excel files corresponding to each table in the schema, with realistic mock data for a 2-month period.

---

## Phase 1: Master Data Tables (Independent/Low Dependency)

### 1. **Locations.xlsx**
**Order: 1st** (No dependencies)

**Columns:**
- location_id (INT)
- title (VARCHAR 100)
- address (TEXT)
- pincode (VARCHAR 10)
- location_type (ENUM: Parking, Delivery Hub, Destination Hub)

**Mock Data Specifications:**
- **Total Records:** ~25 locations
- **Distribution:**
  - 10 Parking locations (various areas in Delhi/NCR)
  - 8 Delivery Hubs (major operational zones)
  - 7 Destination Hubs (client locations)
- **Areas to Cover:** LADOSARAI, OKHLA, FARIDABAD, BALLABGARH, KIRTI NAGAR, BADLI, NAJAFGARH, BADERPUR, Dwarka RTS, Shahpur Jat, Burari
- Include realistic addresses and pincodes for Delhi/NCR

---

### 2. **Employees.xlsx**
**Order: 2nd** (Self-referencing, create after Locations for context)

**Columns:**
- emp_id (INT)
- name (VARCHAR 100)
- contact (VARCHAR 20)
- address (TEXT)
- joining_date (DATE)
- last_date (DATE) - mostly NULL
- designation (ENUM: Driver, Team Lead, Area Manager, Op Manager, Director)
- team_leader_id (INT, FK to Employees)
- manager_id (INT, FK to Employees)

**Mock Data Specifications:**
- **Total Records:** 53 employees (based on attendance data)
- **Hierarchy Structure:**
  - 1 Director (no manager)
  - 2 Op Managers (reporting to Director)
  - 4 Area Managers (reporting to Op Managers)
  - 8 Team Leads (reporting to Area Managers)
  - 38 Drivers (reporting to Team Leads)
- **Use existing employee data** from attendence.md
- Joining dates: Spread across last 2-3 years
- last_date: NULL for active employees, ~5 employees with exit dates
- Assign employee codes to all 53 employees (25 already have codes)
- Include all contact numbers from attendance data

---

### 3. **Clients.xlsx**
**Order: 3rd** (Depends on Locations)

**Columns:**
- client_id (INT)
- name (VARCHAR 100)
- location_id (INT, FK to Locations)

**Mock Data Specifications:**
- **Total Records:** ~15 clients
- **Client Names:** E-commerce companies, logistics companies, retail chains
- Map to Destination Hub locations from Locations table
- Examples: Amazon, Flipkart, Delhivery, Blue Dart, BigBasket, etc.

---

### 4. **Vendors.xlsx**
**Order: 4th** (Depends on Locations)

**Columns:**
- vendor_id (INT)
- name (VARCHAR 100)
- location_id (INT, FK to Locations)

**Mock Data Specifications:**
- **Total Records:** ~8 vendors
- Vehicle suppliers, maintenance vendors, fuel vendors, tire vendors
- Map to various locations
- Include the 3 vendor employees mentioned: Arman, Azaz, Sourav Moraya

---

### 5. **Vehicles.xlsx**
**Order: 5th** (Depends on Locations)

**Columns:**
- vehicle_id (INT)
- reg_no (VARCHAR 20, UNIQUE)
- model_oem (VARCHAR 50)
- ownership_mode (VARCHAR 50)
- status (ENUM: Running, Accidental, Service)
- size (VARCHAR 20)
- insurance_renewal_date (DATE)
- rc_renewal_date (DATE)
- current_location_id (INT, FK to Locations)

**Mock Data Specifications:**
- **Total Records:** 45 vehicles
- **Registration Numbers:** Delhi format (DL-1C-XXXX, DL-8C-XXXX, etc.)
- **Models:** Tata Ace, Mahindra Bolero Pickup, Eicher Pro, Ashok Leyland Dost
- **Ownership Modes:** 
  - 30 Company Owned (67%)
  - 15 Vendor Owned (33%)
- **Status Distribution:**
  - 40 Running (89%)
  - 3 Service (7%)
  - 2 Accidental (4%)
- **Size Categories:** Small (1-2 tons), Medium (3-5 tons), Large (7-10 tons)
- Insurance renewal: Spread across next 12 months
- RC renewal: Spread across next 24 months
- Current locations: Distribute across Parking locations

---

## Phase 2: Transactional Data Tables (High Dependency)

### 6. **Deployments.xlsx**
**Order: 6th** (Depends on Employees, Vehicles, Locations)

**Columns:**
- deployment_id (INT)
- driver_id (INT, FK to Employees - Drivers only)
- vehicle_id (INT, FK to Vehicles)
- client_location_id (INT, FK to Locations)
- parking_location_id (INT, FK to Locations)
- deployment_date (DATE)
- kilometers_driven (DECIMAL 10,2)
- team_lead_id (INT, FK to Employees - Team Leads only)
- deployment_type (VARCHAR 50)
- client_ref_id (VARCHAR 50)
- comments (TEXT)
- start_time (DATETIME)
- end_time (DATETIME)

**Mock Data Specifications:**
- **Total Records:** ~2,000-2,500 deployments (2 months)
- **Date Range:** December 1, 2025 - January 31, 2026 (61 days)
- **Logic:**
  - Average 35-40 deployments per day
  - Each driver typically does 1-2 deployments per day
  - Deployment types: "Delivery", "Return", "Transfer", "Client Service"
  - Start times: Spread from 6:00 AM to 6:00 PM
  - Duration: 2-10 hours per deployment
  - Kilometers: 20-150 km per deployment
  - Client ref IDs: Format like "CLT-DEC-0001", "CLT-JAN-0001"
  - Comments: 30% have comments (delays, issues, notes)
  - Map drivers to their respective team leads
  - Assign appropriate parking and client locations

---

### 7. **Attendance.xlsx**
**Order: 7th** (Depends on Employees)

**Columns:**
- attendance_id (INT)
- emp_id (INT, FK to Employees)
- start_datetime (DATETIME)
- end_datetime (DATETIME)

**Mock Data Specifications:**
- **Total Records:** ~3,000 records (2 months)
- **Date Range:** December 1, 2025 - January 31, 2026
- **Logic:**
  - Each employee: 20-26 working days per month
  - Start times: 8:00 AM - 10:00 AM (with variations)
  - End times: 6:00 PM - 10:00 PM (with variations)
  - Working hours: 8-12 hours per day
  - Include some half-days
  - Some employees with irregular attendance patterns
  - Weekend offs (not everyone, staggered)
  - **Realistic patterns:**
    - Drivers: Longer hours (10-12 hours)
    - Team Leads: Regular hours (9-10 hours)
    - Managers: Standard hours (9 hours)

---

### 8. **Reimbursements.xlsx**
**Order: 8th** (Depends on Vehicles)

**Columns:**
- reimbursement_id (INT)
- vehicle_id (INT, FK to Vehicles)
- amount (DECIMAL 10,2)
- expense_date (DATE)
- expense_type (ENUM: Toll, Puncture, Other)

**Mock Data Specifications:**
- **Total Records:** ~200-300 reimbursements (2 months)
- **Date Range:** December 1, 2025 - January 31, 2026
- **Logic:**
  - Average 3-5 reimbursements per vehicle over 2 months
  - **Toll expenses:** ₹50-500, most common (60%)
  - **Puncture expenses:** ₹300-800 (25%)
  - **Other expenses:** ₹100-1500 (15%) - minor repairs, parking, etc.
  - Expenses tied to active vehicles only
  - Higher frequency for vehicles with more deployments

---

## Phase 3: Implementation Steps

### Step 1: Data Generation Order
1. Locations.xlsx
2. Employees.xlsx (use existing data from attendence.md)
3. Clients.xlsx
4. Vendors.xlsx
5. Vehicles.xlsx
6. Deployments.xlsx
7. Attendance.xlsx
8. Reimbursements.xlsx

### Step 2: File Structure Requirements
Each Excel file should have:
- **Sheet Name:** Same as table name
- **Header Row:** Bold, with background color
- **Data Validation:** Where applicable (ENUM fields as dropdowns)
- **Number Formatting:** Appropriate formats for dates, decimals, phone numbers
- **Column Width:** Auto-adjusted for readability

### Step 3: Data Relationships to Maintain
- All foreign keys must reference existing records
- Employee hierarchy must be valid (no circular references)
- Deployment dates must align with attendance dates
- Vehicle status should align with deployment frequency
- Reimbursement dates should correlate with deployment dates

### Step 4: Realistic Business Logic
- **Peak days:** More deployments on weekdays
- **Seasonal patterns:** Slightly higher activity in December (holiday season)
- **Vehicle maintenance:** Vehicles in service have no deployments
- **Driver availability:** Drivers present in attendance can have deployments
- **Geographic consistency:** Parking and client locations should be logical

### Step 5: Data Validation Rules
- Phone numbers: 10 digits, Indian format
- Registration numbers: Valid Delhi format
- Dates: No future dates beyond Jan 31, 2026
- Foreign keys: All references must exist
- ENUM values: Strictly follow defined values
- Amounts: Positive values only

---

## Phase 4: Tools & Approach

### Recommended Tools:
1. **Python + openpyxl/xlsxwriter:** For programmatic generation
2. **Faker library:** For realistic names, addresses, phone numbers
3. **Pandas:** For data manipulation and validation
4. **Random with seed:** For reproducible results

### Python Script Structure:
```python
# 1. Generate master data tables (Locations, Employees, Clients, Vendors, Vehicles)
# 2. Create relationship mappings (employee hierarchy, location assignments)
# 3. Generate transactional data (Deployments, Attendance, Reimbursements)
# 4. Apply business logic and constraints
# 5. Validate all foreign key relationships
# 6. Export to Excel with formatting
```

---

## Phase 5: Validation Checklist

### Data Integrity Checks:
- [ ] All foreign keys reference existing records
- [ ] No NULL values in NOT NULL columns
- [ ] ENUM values match schema definitions
- [ ] Dates are in correct format and range
- [ ] Phone numbers are 10 digits
- [ ] Registration numbers are unique
- [ ] Employee hierarchy has no circular references
- [ ] Deployment dates have corresponding attendance records
- [ ] Vehicles in service/accidental have reduced deployments
- [ ] Total deployments match realistic business volumes

### Business Logic Validation:
- [ ] Driver-vehicle assignments are realistic
- [ ] Work hours align with industry standards
- [ ] Reimbursement amounts are reasonable
- [ ] Geographic locations are consistent
- [ ] Peak/off-peak patterns are visible
- [ ] Employee utilization rates are realistic (60-80%)

---

## Expected Deliverables

### 8 Excel Files:
1. **Locations.xlsx** - 25 records
2. **Employees.xlsx** - 53 records
3. **Clients.xlsx** - 15 records
4. **Vendors.xlsx** - 8 records
5. **Vehicles.xlsx** - 45 records
6. **Deployments.xlsx** - 2,000-2,500 records
7. **Attendance.xlsx** - 3,000 records
8. **Reimbursements.xlsx** - 200-300 records

### Summary Statistics Document:
- Record counts per table
- Data distribution summaries
- Validation results
- Known data patterns and assumptions

---

## Timeline Estimate

- **Phase 1 (Master Data):** 2-3 hours
- **Phase 2 (Transactional Data):** 4-5 hours
- **Phase 3 (Validation):** 1-2 hours
- **Total:** 7-10 hours

---

## Next Steps

1. Review and approve this plan
2. Set up Python environment with required libraries
3. Begin with Phase 1 - Master data generation
4. Iteratively generate and validate each table
5. Create final Excel files with formatting
6. Generate summary statistics document
