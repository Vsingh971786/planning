#!/usr/bin/env python3
"""
Generate realistic attendance data for all employees
"""
import random
from datetime import datetime, timedelta
from collections import defaultdict

# Date range: Past 6 months (August 2025 to January 2026)
end_date = datetime(2026, 1, 29)
start_date = datetime(2025, 8, 2)

# Employee categories based on employees.csv
management = {
    1: ("PRAMOD SHARMA", "Branch Head", None),  # Works from main office
    4: ("SURAJ GUPTA", "Op Manager", None),
    60: ("ABHISHEK KUMAR", "Area Manager", None),
    61: ("ABHISHEK KOUSHAL", "Data Manager", None),
}

support_staff = {
    2: ("VIJAY KUMAR SINGH", "IT Manager", None),
    3: ("VIMALESH PANDEY", "Maintenance Incharge", None),
    62: ("MONISH MALIK", "Mail Man", None),
}

team_leads = {
    5: ("PRITHVI RAJ", None),
    6: ("DHARMEDRA", 12),  # AALI
    7: ("RAHUL CHOUHAN", 14),  # GREATER NOIDA
    8: ("RAHUL YADAV", 12),  # AALI
    9: ("SOURAV-TL", 16),  # RANGPURI
    10: ("SAMAY SINGH", 20),  # GGN PARKING
    11: ("SANTOSH", 14),  # GREATER NOIDA
}

# Driver IDs - all other employees (12-76 excluding management/support)
drivers = [
    12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30,
    31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49,
    50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 63, 64, 65, 66, 67, 68, 69, 70, 71,
    72, 73, 74, 75, 76
]

# Location assignments (based on address in employees.csv)
driver_locations = {
    # OKHLA area (location_id=2)
    13: 2, 23: 2, 27: 2, 29: 2, 31: 2, 32: 2, 41: 2, 44: 2, 53: 2,
    # FARIDABAD area (location_id=4)
    18: 4, 36: 4, 47: 4, 48: 4, 52: 4, 55: 4, 56: 4,
    # KIRTI NAGAR area (location_id=5)
    64: 5, 68: 5, 71: 5, 72: 5, 75: 5,
    # BADLI area (location_id=6)
    67: 6, 69: 6,
    # NAJAFGARH area (location_id=7)
    74: 7, 76: 7,
    # BADARPUR area (location_id=8)
    42: 8, 57: 8,
    # DWARKA RTS area (location_id=9)
    63: 9, 66: 9,
    # SHAHPUR JAT area (location_id=10)
    46: 10,
    # BURARI area (location_id=11)
    70: 11,
    # SULTANPURI area (location_id=13)
    51: 13,
    # LADOSARAI area (location_id=1)
    21: 1, 40: 1,
    # BALLABGARH area (location_id=3)
    # Default to OKHLA for unmapped drivers
}

# Default location for drivers without specific assignment
for driver_id in drivers:
    if driver_id not in driver_locations:
        driver_locations[driver_id] = 2  # Default to OKHLA

# Main office location for management and support
main_office_location = 1  # LADOSARAI

def is_working_day(date, emp_id, emp_type):
    """Determine if employee works on this date"""
    day_of_week = date.weekday()
    
    # Management and support: Monday-Saturday (95% attendance)
    if emp_type in ['management', 'support', 'team_lead']:
        if day_of_week == 6:  # Sunday
            return False
        return random.random() < 0.95
    
    # Drivers: Variable schedules (70-85% attendance)
    # New employees might have lower attendance initially
    if emp_id in [13, 14, 16, 17, 18, 19, 20, 21, 22, 23, 25, 28, 29, 30, 34, 35,
                  37, 38, 39, 40, 43, 44, 45, 46, 48, 49, 50, 51, 52, 54, 55, 58,
                  59, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76]:
        # New employees - started showing up more recently
        days_since_start = (date - datetime(2026, 1, 24)).days
        if days_since_start < 0:
            return False  # Didn't start yet
        attendance_rate = 0.70
    else:
        # Active/established drivers
        attendance_rate = 0.82
    
    if day_of_week == 6:  # Sunday - lower chance
        attendance_rate *= 0.3
    
    return random.random() < attendance_rate

def generate_shift_times(date, emp_type, emp_id=None):
    """Generate realistic shift start and end times"""
    if emp_type == 'management':
        # Management: 9:30 AM - 6:30 PM (with variation)
        start_hour = random.choice([9, 10])
        start_minute = random.choice([0, 15, 30])
        duration = timedelta(hours=random.randint(8, 10))
        
    elif emp_type == 'support':
        # Support staff: 9:00 AM - 6:00 PM (with variation)
        start_hour = random.choice([8, 9, 9, 10])
        start_minute = random.choice([0, 15, 30])
        duration = timedelta(hours=random.randint(8, 10))
        
    elif emp_type == 'team_lead':
        # Team leads: 7:00 AM - 5:00 PM (need to be there for drivers)
        start_hour = random.choice([6, 7, 7, 8])
        start_minute = random.choice([0, 15, 30])
        duration = timedelta(hours=random.randint(9, 11))
        
    else:  # drivers
        # Drivers: Variable shifts based on deployments
        # Morning shift (most common)
        if random.random() < 0.75:
            start_hour = random.choice([6, 6, 7, 8])
            start_minute = random.choice([0, 15, 30])
            duration = timedelta(hours=random.randint(8, 12))
        else:
            # Afternoon/evening shift
            start_hour = random.choice([10, 11, 14])
            start_minute = random.choice([0, 15, 30, 45])
            duration = timedelta(hours=random.randint(4, 8))
    
    start_time = date.replace(hour=start_hour, minute=start_minute, second=0, microsecond=0)
    end_time = start_time + duration
    
    # Add some random variation to end time
    end_time += timedelta(minutes=random.randint(-30, 45))
    
    return start_time, end_time

def get_employee_type(emp_id):
    """Get employee type for attendance pattern"""
    if emp_id in management:
        return 'management'
    elif emp_id in support_staff:
        return 'support'
    elif emp_id in team_leads:
        return 'team_lead'
    else:
        return 'driver'

def get_location_for_employee(emp_id, emp_type):
    """Get location where employee works"""
    if emp_type in ['management', 'support']:
        return main_office_location
    elif emp_type == 'team_lead':
        if emp_id in team_leads and team_leads[emp_id][1] is not None:
            return team_leads[emp_id][1]
        return main_office_location
    else:  # driver
        return driver_locations.get(emp_id, 2)

# Generate attendance records
attendance_records = []
attendance_id = 1

# Get all employee IDs
all_employees = list(management.keys()) + list(support_staff.keys()) + list(team_leads.keys()) + drivers

print(f"Generating attendance data from {start_date.date()} to {end_date.date()}")
print(f"Total employees: {len(all_employees)}")

# Generate attendance for each day
current_date = start_date
while current_date <= end_date:
    for emp_id in all_employees:
        emp_type = get_employee_type(emp_id)
        
        if is_working_day(current_date, emp_id, emp_type):
            start_time, end_time = generate_shift_times(current_date, emp_type, emp_id)
            location_id = get_location_for_employee(emp_id, emp_type)
            
            attendance_records.append({
                'attendance_id': attendance_id,
                'emp_id': emp_id,
                'start_datetime': start_time,
                'end_datetime': end_time,
                'location_id': location_id
            })
            attendance_id += 1
    
    current_date += timedelta(days=1)

print(f"Total attendance records generated: {len(attendance_records)}")

# Write to SQL file
output_file = '/Users/vijaysingh/Documents/work/ewego/db_data/attendance.sql'
with open(output_file, 'w') as f:
    f.write("-- Attendance Data\n")
    f.write(f"-- Generated on {datetime.now().strftime('%Y-%m-%d %H:%M:%S')}\n")
    f.write(f"-- Period: {start_date.date()} to {end_date.date()}\n")
    f.write(f"-- Total Records: {len(attendance_records)}\n\n")
    
    # Write in batches of 50
    batch_size = 50
    for i in range(0, len(attendance_records), batch_size):
        batch = attendance_records[i:i+batch_size]
        
        f.write("INSERT INTO Attendance (attendance_id, emp_id, start_datetime, end_datetime, location_id) VALUES\n")
        
        for idx, record in enumerate(batch):
            start_str = record['start_datetime'].strftime('%Y-%m-%d %H:%M:%S')
            end_str = record['end_datetime'].strftime('%Y-%m-%d %H:%M:%S')
            
            f.write(f"({record['attendance_id']}, {record['emp_id']}, '{start_str}', '{end_str}', {record['location_id']})")
            
            if idx < len(batch) - 1:
                f.write(",\n")
            else:
                f.write(";\n\n")

print(f"Attendance data written to {output_file}")

# Print some statistics
print("\n--- Statistics ---")
print(f"Date range: {start_date.date()} to {end_date.date()}")
print(f"Total days: {(end_date - start_date).days + 1}")
print(f"Total employees: {len(all_employees)}")
print(f"Total attendance records: {len(attendance_records)}")
print(f"Average attendance per day: {len(attendance_records) / ((end_date - start_date).days + 1):.1f}")

# Attendance by employee type
management_count = sum(1 for r in attendance_records if r['emp_id'] in management)
support_count = sum(1 for r in attendance_records if r['emp_id'] in support_staff)
team_lead_count = sum(1 for r in attendance_records if r['emp_id'] in team_leads)
driver_count = sum(1 for r in attendance_records if r['emp_id'] in drivers)

print(f"\nAttendance breakdown:")
print(f"  Management: {management_count} records")
print(f"  Support Staff: {support_count} records")
print(f"  Team Leads: {team_lead_count} records")
print(f"  Drivers: {driver_count} records")
