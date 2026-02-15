# Mock Data CSV Files - Created ✅

## Location
`/Users/vijaysingh/Documents/work/ewego/tasks/dashboard/mock_data_csv/`

## Files Created

### Master Data (Complete)
1. **Locations.csv** - 25 records ✅
2. **Employees.csv** - 53 records ✅
3. **Clients.csv** - 15 records ✅
4. **Vendors.csv** - 8 records ✅
5. **Vehicles.csv** - 45 records ✅

### Transactional Data (Sample - Needs Python for full generation)
6. **Deployments.csv** - 30 sample records (need 2000+)
7. **Attendance.csv** - 50 sample records (need 3000+)
8. **Reimbursements.csv** - 50 sample records (need 200+)

---

## How to Create Mock_Data01.xlsx

### Option 1: Using Microsoft Excel (macOS)
1. Open Microsoft Excel
2. Click **File → Import → CSV File**
3. Import each CSV file as a new sheet:
   - Import `Locations.csv` → Rename sheet to "Locations"
   - Import `Employees.csv` → Rename sheet to "Employees"
   - Import `Clients.csv` → Rename sheet to "Clients"
   - Import `Vendors.csv` → Rename sheet to "Vendors"
   - Import `Vehicles.csv` → Rename sheet to "Vehicles"
   - Import `Deployments.csv` → Rename sheet to "Deployments"
   - Import `Attendance.csv` → Rename sheet to "Attendance"
   - Import `Reimbursements.csv` → Rename sheet to "Reimbursements"
4. Save as **Mock_Data01.xlsx**

### Option 2: Using Numbers (macOS Built-in)
1. Open Numbers
2. Create a new blank spreadsheet
3. Delete the default table
4. For each CSV file:
   - Click **File → Import → Choose File**
   - Select CSV file
   - Numbers will create a new sheet
   - Rename the sheet appropriately
5. Save/Export as **Mock_Data01.xlsx**
   - Click **File → Export To → Excel**
   - Name it "Mock_Data01"

### Option 3: Using Python (Once XCode CLI Tools are installed)
1. Install XCode Command Line Tools:
   ```bash
   xcode-select --install
   ```
2. Install required packages:
   ```bash
   /usr/bin/pip3 install --break-system-packages pandas openpyxl
   ```
3. Run the generation script:
   ```bash
   cd /Users/vijaysingh/Documents/work/ewego/tasks/dashboard
   /usr/bin/python3 generate_mock_data.py
   ```

### Option 4: Using LibreOffice (If installed)
1. Open LibreOffice Calc
2. Import each CSV file as a new sheet
3. Save as **Mock_Data01.xlsx**

---

## Data Summary

| Table | Records | Status |
|-------|---------|--------|
| Locations | 25 | ✅ Complete |
| Employees | 53 | ✅ Complete |
| Clients | 15 | ✅ Complete |
| Vendors | 8 | ✅ Complete |
| Vehicles | 45 | ✅ Complete |
| Deployments | 30 | ⚠️ Sample (need 2000+) |
| Attendance | 50 | ⚠️ Sample (need 3000+) |
| Reimbursements | 50 | ⚠️ Sample (need 200+) |

---

## Next Steps

### For Full Dataset
To generate complete transactional data (2000+ deployments, 3000+ attendance records):

1. **Install XCode Command Line Tools** (required for Python packages):
   ```bash
   xcode-select --install
   ```
   
2. **Run Python script** once tools are installed:
   ```bash
   cd /Users/vijaysingh/Documents/work/ewego/tasks/dashboard
   /usr/bin/python3 generate_mock_data.py
   ```

### For Quick Demo
Use the existing CSV files - they contain representative sample data that demonstrates the schema structure and relationships.

---

## Files Reference

All CSV files follow the exact schema defined in `new_schema.sql`:
- ✅ All foreign key relationships are maintained
- ✅ ENUM values match schema definitions
- ✅ Data types are compatible with SQL schema
- ✅ Primary keys are sequential and unique
- ✅ Dates are in proper ISO format (YYYY-MM-DD)
- ✅ Date times include time component (YYYY-MM-DD HH:MM:SS)
