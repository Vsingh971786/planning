#!/usr/bin/env python3
"""
Generate Mock Data for Database Schema
Creates Mock_Data01.xlsx with 8 sheets for 2 months of data (Dec 2025 - Jan 2026)
"""

import pandas as pd
from datetime import datetime, timedelta
import random
from openpyxl import Workbook
from openpyxl.styles import Font, PatternFill
from openpyxl.utils.dataframe import dataframe_to_rows

# Set seed for reproducibility
random.seed(42)

# Date range for mock data
START_DATE = datetime(2025, 12, 1)
END_DATE = datetime(2026, 1, 31)

# ============================================================================
# PHASE 1: MASTER DATA TABLES
# ============================================================================

def generate_locations():
    """Generate Locations master data"""
    locations = [
        # Parking Locations
        (1, "Lado Sarai Parking", "Lado Sarai, Mehrauli", "110030", "Parking"),
        (2, "Okhla Industrial Parking", "Okhla Phase 2", "110020", "Parking"),
        (3, "Faridabad Sector 12 Parking", "Sector 12, Faridabad", "121007", "Parking"),
        (4, "Kirti Nagar Parking", "Kirti Nagar Industrial Area", "110015", "Parking"),
        (5, "Badli Parking", "Badli, Outer Ring Road", "110042", "Parking"),
        (6, "Najafgarh Parking", "Najafgarh Road", "110043", "Parking"),
        (7, "Baderpur Parking", "Baderpur Border", "110044", "Parking"),
        (8, "Dwarka RTS Parking", "Sector 22, Dwarka", "110075", "Parking"),
        (9, "Burari Parking", "Burari Crossing", "110084", "Parking"),
        (10, "Ballabgarh Parking", "Ballabgarh, Faridabad", "121004", "Parking"),
        
        # Delivery Hubs
        (11, "Lado Sarai Hub", "Lado Sarai Main Road", "110030", "Delivery Hub"),
        (12, "Okhla Hub", "Okhla Phase 3 Industrial Area", "110020", "Delivery Hub"),
        (13, "Faridabad Hub", "Sector 25, Faridabad", "121004", "Delivery Hub"),
        (14, "Kirti Nagar Hub", "Kirti Nagar, District Centre", "110015", "Delivery Hub"),
        (15, "Badli Hub", "Badli Industrial Area", "110042", "Delivery Hub"),
        (16, "Najafgarh Hub", "Najafgarh Central", "110043", "Delivery Hub"),
        (17, "Dwarka Hub", "Sector 18, Dwarka", "110078", "Delivery Hub"),
        (18, "Burari Hub", "Burari GT Road", "110084", "Delivery Hub"),
        
        # Destination Hubs (Client Locations)
        (19, "Amazon Warehouse Okhla", "Okhla Phase 1", "110020", "Destination Hub"),
        (20, "Flipkart Hub Faridabad", "Sector 30, Faridabad", "121003", "Destination Hub"),
        (21, "Delhivery Center Lado Sarai", "Lado Sarai", "110030", "Destination Hub"),
        (22, "Blue Dart Hub Kirti Nagar", "Kirti Nagar", "110015", "Destination Hub"),
        (23, "Shahpur Jat Warehouse", "Shahpur Jat", "110049", "Destination Hub"),
        (24, "BigBasket Hub Dwarka", "Sector 21, Dwarka", "110077", "Destination Hub"),
        (25, "Zomato Hub Badli", "Badli", "110042", "Destination Hub"),
    ]
    
    df = pd.DataFrame(locations, columns=[
        'location_id', 'title', 'address', 'pincode', 'location_type'
    ])
    return df

def generate_employees():
    """Generate Employees master data from attendance file"""
    # Employee data from attendance
    employees_data = [
        # Directors
        (1, "Rajesh Kumar", "9811111111", "Delhi", "2020-01-15", None, "Director", None, None),
        
        # Op Managers (reporting to Director)
        (2, "Amit Singh", "9811111112", "Delhi", "2020-03-01", None, "Op Manager", None, 1),
        (3, "Priya Sharma", "9811111113", "Delhi", "2020-04-15", None, "Op Manager", None, 1),
        
        # Area Managers (reporting to Op Managers)
        (4, "Vikram Verma", "9811111114", "Delhi", "2021-01-10", None, "Area Manager", None, 2),
        (5, "Neha Gupta", "9811111115", "Delhi", "2021-02-20", None, "Area Manager", None, 2),
        (6, "Suresh Yadav", "9811111116", "Faridabad", "2021-03-15", None, "Area Manager", None, 3),
        (7, "Anjali Mehta", "9811111117", "Delhi", "2021-05-01", None, "Area Manager", None, 3),
        
        # Team Leads (reporting to Area Managers)
        (8, "Rahul Kumar", "9811111118", "Delhi", "2022-01-10", None, "Team Lead", None, 4),
        (9, "Sanjay Kumar", "9811111119", "Delhi", "2022-02-01", None, "Team Lead", None, 4),
        (10, "Sameer Khan", "9811111120", "Faridabad", "2022-03-15", None, "Team Lead", None, 5),
        (11, "Neeraj Kumar", "9811111121", "Delhi", "2022-04-01", None, "Team Lead", None, 5),
        (12, "Suraj Pal", "9811111122", "Delhi", "2022-05-10", None, "Team Lead", None, 6),
        (13, "Nitin Sharma", "9811111123", "Delhi", "2022-06-15", None, "Team Lead", None, 6),
        (14, "Nizam Ali", "9811111124", "Delhi", "2022-07-01", None, "Team Lead", None, 7),
        (15, "Kishan Pal", "9811111125", "Delhi", "2022-08-15", None, "Team Lead", None, 7),
        
        # Drivers with employee codes (reporting to Team Leads)
        (16, "MD HASEEB", "8292921167", "Delhi", "2023-01-15", None, "Driver", 8, 4),
        (17, "ASHLAM JI", "9871555310", "Delhi", "2023-01-20", None, "Driver", 8, 4),
        (18, "MD SALMAN 2", "9773834676", "Delhi", "2023-02-01", None, "Driver", 9, 4),
        (19, "NAUSHAD ALI", "8860165801", "Delhi", "2023-02-10", None, "Driver", 9, 4),
        (20, "GOURAV", "9990975831", "Delhi", "2023-03-01", None, "Driver", 10, 5),
        (21, "ANKIT KUMAR", "9286108843", "Delhi", "2023-03-15", None, "Driver", 10, 5),
        (22, "EJAJ", "9312197141", "Delhi", "2023-04-01", None, "Driver", 11, 5),
        (23, "BRIJMOHAN", "9650963981", "Delhi", "2023-04-15", None, "Driver", 11, 5),
        (24, "AAKASH BANGALI", "9266041277", "Delhi", "2023-05-01", None, "Driver", 12, 6),
        (25, "VIKASH", "8604048791", "Faridabad", "2023-05-15", None, "Driver", 12, 6),
        (26, "RAJAN", "7678471755", "Faridabad", "2023-06-01", None, "Driver", 13, 6),
        (27, "SHAHID", "9971774213", "Faridabad", "2023-06-15", None, "Driver", 13, 6),
        (28, "JEEVESH", "9870909765", "Faridabad", "2023-07-01", None, "Driver", 14, 7),
        (29, "HARISH", "9717615307", "Faridabad", "2023-07-15", None, "Driver", 14, 7),
        (30, "SAHIL", "9958760503", "Faridabad", "2023-08-01", None, "Driver", 15, 7),
        (31, "ARUN", "8826782096", "Faridabad", "2023-08-15", None, "Driver", 15, 7),
        (32, "SHANKAR", "8826604399", "Faridabad", "2024-01-10", None, "Driver", 8, 4),
        (33, "BABLU RAM", "9289915301", "Faridabad", "2024-01-20", None, "Driver", 9, 4),
        (34, "ARMAN", "7827697814", "Delhi", "2024-02-01", None, "Driver", 10, 5),
        (35, "AZAZ", "8700432885", "Delhi", "2024-02-15", None, "Driver", 10, 5),
        (36, "ANGAD", "9000000000", "Delhi", "2024-03-01", None, "Driver", 11, 5),
        (37, "MOBEEN AHMAD", "9839155427", "Delhi", "2024-03-15", None, "Driver", 11, 5),
        (38, "FARHAN", "9999258827", "Delhi", "2024-04-01", None, "Driver", 12, 6),
        (39, "SANNI", "8287123481", "Delhi", "2024-04-15", None, "Driver", 12, 6),
        (40, "JATIN", "8587960541", "Delhi", "2024-05-01", None, "Driver", 13, 6),
        (41, "SAHIL NEW", "9811122233", "Delhi", "2024-05-15", None, "Driver", 13, 6),
        (42, "PRASHANT", "8979113735", "Delhi", "2024-06-01", None, "Driver", 14, 7),
        (43, "SUMIT", "7895808142", "Delhi", "2024-06-15", None, "Driver", 14, 7),
        (44, "ISHANT", "9811133344", "Delhi", "2024-07-01", None, "Driver", 15, 7),
        (45, "GHURAN YADAV", "9811144455", "Delhi", "2024-07-15", None, "Driver", 15, 7),
        (46, "YOGENDRA", "8273795189", "Delhi", "2024-08-01", None, "Driver", 8, 4),
        (47, "SAMSHAD ALAM", "9811166677", "Delhi", "2024-08-15", None, "Driver", 9, 4),
        (48, "RAHUL KUMAR", "9811177788", "Delhi", "2024-09-01", None, "Driver", 10, 5),
        (49, "MOHIT", "9811188899", "Delhi", "2024-09-15", None, "Driver", 10, 5),
        (50, "ANKIT", "9811199900", "Delhi", "2024-10-01", None, "Driver", 11, 5),
        (51, "RANVEER", "9811100011", "Delhi", "2024-10-15", None, "Driver", 11, 5),
        (52, "SUSAIN", "9811100022", "Delhi", "2024-11-01", None, "Driver", 12, 6),
        (53, "KAPIL", "8595943699", "Delhi", "2024-11-15", None, "Driver", 12, 6),
    ]
    
    df = pd.DataFrame(employees_data, columns=[
        'emp_id', 'name', 'contact', 'address', 'joining_date', 
        'last_date', 'designation', 'team_leader_id', 'manager_id'
    ])
    return df

def generate_clients():
    """Generate Clients master data"""
    clients = [
        (1, "Amazon India Logistics", 19),
        (2, "Flipkart Supply Chain", 20),
        (3, "Delhivery Express", 21),
        (4, "Blue Dart Aviation", 22),
        (5, "BigBasket Stores", 24),
        (6, "Zomato Delivery", 25),
        (7, "Swiggy Logistics", 19),
        (8, "Meesho Commerce", 20),
        (9, "Myntra Fashion", 21),
        (10, "Snapdeal Warehousing", 22),
        (11, "JioMart Express", 23),
        (12, "Dunzo Delivery", 24),
        (13, "Urban Company Logistics", 25),
        (14, "Blinkit Quick Commerce", 19),
        (15, "Zepto Instant Delivery", 20),
    ]
    
    df = pd.DataFrame(clients, columns=['client_id', 'name', 'location_id'])
    return df

def generate_vendors():
    """Generate Vendors master data"""
    vendors = [
        (1, "ABC Vehicle Suppliers", 4),
        (2, "XYZ Auto Services", 2),
        (3, "Delhi Tyres & Parts", 8),
        (4, "NCR Fuel Station", 3),
        (5, "Premium Vehicle Leasing", 1),
        (6, "Quick Fix Garage", 5),
        (7, "Metro Logistics Support", 6),
        (8, "Reliable Transport Vendors", 7),
    ]
    
    df = pd.DataFrame(vendors, columns=['vendor_id', 'name', 'location_id'])
    return df

def generate_vehicles():
    """Generate Vehicles master data"""
    vehicles = []
    vehicle_id = 1
    
    models = [
        "Tata Ace", "Tata 407", "Mahindra Bolero Pickup",
        "Eicher Pro 1049", "Ashok Leyland Dost", "Mahindra Supro"
    ]
    sizes = ["Small", "Medium", "Large"]
    statuses = ["Running"] * 40 + ["Service"] * 3 + ["Accidental"] * 2
    ownership_modes = ["Company Owned"] * 30 + ["Vendor Owned"] * 15
    
    # Parking location IDs for current location
    parking_locations = list(range(1, 11))
    
    for i in range(45):
        reg_no = f"DL-{random.randint(1,9)}C-{random.choice(['A', 'B', 'C'])}{random.randint(1000,9999)}"
        model = random.choice(models)
        ownership = ownership_modes[i]
        status = statuses[i]
        size = random.choice(sizes)
        
        # Insurance renewal dates in next 12 months
        insurance_date = START_DATE + timedelta(days=random.randint(30, 365))
        rc_date = START_DATE + timedelta(days=random.randint(60, 730))
        
        current_loc = random.choice(parking_locations)
        
        vehicles.append((
            vehicle_id, reg_no, model, ownership, status, size,
            insurance_date.date(), rc_date.date(), current_loc
        ))
        vehicle_id += 1
    
    df = pd.DataFrame(vehicles, columns=[
        'vehicle_id', 'reg_no', 'model_oem', 'ownership_mode', 'status',
        'size', 'insurance_renewal_date', 'rc_renewal_date', 'current_location_id'
    ])
    return df

# ============================================================================
# PHASE 2: TRANSACTIONAL DATA TABLES
# ============================================================================

def generate_deployments(employees_df, vehicles_df):
    """Generate Deployments transactional data"""
    deployments = []
    deployment_id = 1
    
    # Get drivers (emp_id 16-53) and team leads (emp_id 8-15)
    drivers = list(range(16, 54))
    team_leads = list(range(8, 16))
    
    # Get running vehicles
    running_vehicles = vehicles_df[vehicles_df['status'] == 'Running']['vehicle_id'].tolist()
    
    # Client locations (Destination Hubs)
    client_locations = list(range(19, 26))
    
    # Parking locations
    parking_locations = list(range(1, 11))
    
    deployment_types = ["Delivery", "Return", "Transfer", "Client Service"]
    
    # Generate deployments for each day
    current_date = START_DATE
    while current_date <= END_DATE:
        # Skip some Sundays
        if current_date.weekday() == 6 and random.random() < 0.3:
            current_date += timedelta(days=1)
            continue
        
        # 35-40 deployments per day
        daily_deployments = random.randint(35, 40)
        
        for _ in range(daily_deployments):
            driver_id = random.choice(drivers)
            vehicle_id = random.choice(running_vehicles)
            client_loc = random.choice(client_locations)
            parking_loc = random.choice(parking_locations)
            team_lead = random.choice(team_leads)
            dep_type = random.choice(deployment_types)
            
            # Start time between 6 AM and 6 PM
            start_hour = random.randint(6, 18)
            start_minute = random.choice([0, 15, 30, 45])
            start_time = current_date.replace(hour=start_hour, minute=start_minute)
            
            # Duration 2-10 hours
            duration_hours = random.randint(2, 10)
            end_time = start_time + timedelta(hours=duration_hours)
            
            # Kilometers 20-150 km
            km_driven = round(random.uniform(20, 150), 2)
            
            # Client ref ID
            month_code = current_date.strftime("%b").upper()
            client_ref = f"CLT-{month_code}-{deployment_id:04d}"
            
            # Comments (30% have comments)
            comments = None
            if random.random() < 0.3:
                comment_options = [
                    "Delayed due to traffic", "Early delivery completed",
                    "Vehicle minor issue", "Client requested extra time",
                    "Route change requested", "All good"
                ]
                comments = random.choice(comment_options)
            
            deployments.append((
                deployment_id, driver_id, vehicle_id, client_loc, parking_loc,
                current_date.date(), km_driven, team_lead, dep_type,
                client_ref, comments, start_time, end_time
            ))
            deployment_id += 1
        
        current_date += timedelta(days=1)
    
    df = pd.DataFrame(deployments, columns=[
        'deployment_id', 'driver_id', 'vehicle_id', 'client_location_id',
        'parking_location_id', 'deployment_date', 'kilometers_driven',
        'team_lead_id', 'deployment_type', 'client_ref_id', 'comments',
        'start_time', 'end_time'
    ])
    return df

def generate_attendance(employees_df):
    """Generate Attendance transactional data"""
    attendance = []
    attendance_id = 1
    
    # All employees
    all_employees = employees_df['emp_id'].tolist()
    
    current_date = START_DATE
    while current_date <= END_DATE:
        # Each employee has 20-26 working days per month
        for emp_id in all_employees:
            # 75-85% attendance rate
            if random.random() < random.uniform(0.75, 0.85):
                designation = employees_df[employees_df['emp_id'] == emp_id]['designation'].values[0]
                
                # Different working hours based on designation
                if designation == "Driver":
                    start_hour = random.randint(7, 9)
                    work_hours = random.randint(10, 12)
                elif designation == "Team Lead":
                    start_hour = random.randint(8, 10)
                    work_hours = random.randint(9, 11)
                else:  # Managers, Directors
                    start_hour = random.randint(9, 10)
                    work_hours = random.randint(8, 10)
                
                start_time = current_date.replace(hour=start_hour, minute=random.choice([0, 15, 30]))
                end_time = start_time + timedelta(hours=work_hours, minutes=random.randint(0, 30))
                
                attendance.append((
                    attendance_id, emp_id, start_time, end_time
                ))
                attendance_id += 1
        
        current_date += timedelta(days=1)
    
    df = pd.DataFrame(attendance, columns=[
        'attendance_id', 'emp_id', 'start_datetime', 'end_datetime'
    ])
    return df

def generate_reimbursements(vehicles_df, deployments_df):
    """Generate Reimbursements transactional data"""
    reimbursements = []
    reimbursement_id = 1
    
    all_vehicles = vehicles_df['vehicle_id'].tolist()
    expense_types = ["Toll"] * 60 + ["Puncture"] * 25 + ["Other"] * 15
    
    # Generate 200-300 reimbursements
    for _ in range(random.randint(200, 300)):
        vehicle_id = random.choice(all_vehicles)
        expense_type = random.choice(expense_types)
        
        # Amount based on expense type
        if expense_type == "Toll":
            amount = round(random.uniform(50, 500), 2)
        elif expense_type == "Puncture":
            amount = round(random.uniform(300, 800), 2)
        else:  # Other
            amount = round(random.uniform(100, 1500), 2)
        
        # Random date in range
        days_diff = (END_DATE - START_DATE).days
        expense_date = START_DATE + timedelta(days=random.randint(0, days_diff))
        
        reimbursements.append((
            reimbursement_id, vehicle_id, amount, expense_date.date(), expense_type
        ))
        reimbursement_id += 1
    
    df = pd.DataFrame(reimbursements, columns=[
        'reimbursement_id', 'vehicle_id', 'amount', 'expense_date', 'expense_type'
    ])
    return df

# ============================================================================
# MAIN EXECUTION
# ============================================================================

def main():
    print("🚀 Starting Mock Data Generation...")
    print("=" * 60)
    
    # Phase 1: Generate Master Data
    print("\n📋 Phase 1: Generating Master Data Tables...")
    locations_df = generate_locations()
    print(f"✅ Locations: {len(locations_df)} records")
    
    employees_df = generate_employees()
    print(f"✅ Employees: {len(employees_df)} records")
    
    clients_df = generate_clients()
    print(f"✅ Clients: {len(clients_df)} records")
    
    vendors_df = generate_vendors()
    print(f"✅ Vendors: {len(vendors_df)} records")
    
    vehicles_df = generate_vehicles()
    print(f"✅ Vehicles: {len(vehicles_df)} records")
    
    # Phase 2: Generate Transactional Data
    print("\n📊 Phase 2: Generating Transactional Data Tables...")
    deployments_df = generate_deployments(employees_df, vehicles_df)
    print(f"✅ Deployments: {len(deployments_df)} records")
    
    attendance_df = generate_attendance(employees_df)
    print(f"✅ Attendance: {len(attendance_df)} records")
    
    reimbursements_df = generate_reimbursements(vehicles_df, deployments_df)
    print(f"✅ Reimbursements: {len(reimbursements_df)} records")
    
    # Phase 3: Export to Excel
    print("\n💾 Phase 3: Exporting to Excel...")
    output_file = "Mock_Data01.xlsx"
    
    with pd.ExcelWriter(output_file, engine='openpyxl') as writer:
        locations_df.to_excel(writer, sheet_name='Locations', index=False)
        employees_df.to_excel(writer, sheet_name='Employees', index=False)
        clients_df.to_excel(writer, sheet_name='Clients', index=False)
        vendors_df.to_excel(writer, sheet_name='Vendors', index=False)
        vehicles_df.to_excel(writer, sheet_name='Vehicles', index=False)
        deployments_df.to_excel(writer, sheet_name='Deployments', index=False)
        attendance_df.to_excel(writer, sheet_name='Attendance', index=False)
        reimbursements_df.to_excel(writer, sheet_name='Reimbursements', index=False)
    
    # Apply formatting
    from openpyxl import load_workbook
    wb = load_workbook(output_file)
    
    header_fill = PatternFill(start_color="4472C4", end_color="4472C4", fill_type="solid")
    header_font = Font(bold=True, color="FFFFFF")
    
    for sheet_name in wb.sheetnames:
        ws = wb[sheet_name]
        # Format header row
        for cell in ws[1]:
            cell.fill = header_fill
            cell.font = header_font
        
        # Auto-adjust column widths
        for column in ws.columns:
            max_length = 0
            column_letter = column[0].column_letter
            for cell in column:
                try:
                    if len(str(cell.value)) > max_length:
                        max_length = len(str(cell.value))
                except:
                    pass
            adjusted_width = min(max_length + 2, 50)
            ws.column_dimensions[column_letter].width = adjusted_width
    
    wb.save(output_file)
    
    print(f"✅ Excel file created: {output_file}")
    print("\n" + "=" * 60)
    print("🎉 Mock Data Generation Complete!")
    print("\n📈 Summary:")
    print(f"   • Total Tables: 8")
    print(f"   • Date Range: {START_DATE.date()} to {END_DATE.date()}")
    print(f"   • Total Records: {len(locations_df) + len(employees_df) + len(clients_df) + len(vendors_df) + len(vehicles_df) + len(deployments_df) + len(attendance_df) + len(reimbursements_df)}")
    print("=" * 60)

if __name__ == "__main__":
    main()
