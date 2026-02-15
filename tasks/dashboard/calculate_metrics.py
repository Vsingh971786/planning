#!/usr/bin/env python3
"""
Calculate logistics metrics from mock data CSV files
Generates a comprehensive metrics.csv file
"""

import csv
from datetime import datetime
from collections import defaultdict

# File paths
BASE_PATH = "/Users/vijaysingh/Documents/work/ewego/tasks/dashboard/mock_data_csv"
OUTPUT_PATH = "/Users/vijaysingh/Documents/work/ewego/tasks/dashboard/logistics_metrics.csv"

# Read CSV files
def read_csv(filename):
    with open(f"{BASE_PATH}/{filename}", 'r') as f:
        return list(csv.DictReader(f))

# Load all data
print("Loading data...")
deployments = read_csv("Deployments.csv")
vehicles = read_csv("Vehicles.csv")
attendance = read_csv("Attendance.csv")
reimbursements = read_csv("Reimbursements.csv")
employees = read_csv("Employees.csv")
clients = read_csv("Clients.csv")

print(f"Loaded: {len(deployments)} deployments, {len(vehicles)} vehicles, "
      f"{len(attendance)} attendance records, {len(employees)} employees")

# Initialize metrics storage
metrics = []

# 1. Number of Deployments (per day, week, month)
print("Calculating deployment metrics...")
deployment_by_date = defaultdict(int)
for dep in deployments:
    date = dep['deployment_date']
    deployment_by_date[date] += 1

for date, count in sorted(deployment_by_date.items()):
    metrics.append({
        'Metric Category': 'Deployments',
        'Metric Name': 'Number of Deployments',
        'Dimension': 'Per Day',
        'Date/Period': date,
        'Value': count,
        'Unit': 'count'
    })

# Weekly and Monthly aggregation
week_counts = defaultdict(int)
month_counts = defaultdict(int)
for dep in deployments:
    date_obj = datetime.strptime(dep['deployment_date'], '%Y-%m-%d')
    week = date_obj.strftime('%Y-W%U')
    month = date_obj.strftime('%Y-%m')
    week_counts[week] += 1
    month_counts[month] += 1

for week, count in sorted(week_counts.items()):
    metrics.append({
        'Metric Category': 'Deployments',
        'Metric Name': 'Number of Deployments',
        'Dimension': 'Per Week',
        'Date/Period': week,
        'Value': count,
        'Unit': 'count'
    })

for month, count in sorted(month_counts.items()):
    metrics.append({
        'Metric Category': 'Deployments',
        'Metric Name': 'Number of Deployments',
        'Dimension': 'Per Month',
        'Date/Period': month,
        'Value': count,
        'Unit': 'count'
    })

# 2. Kilometers Driven
print("Calculating kilometers driven...")
# Per deployment
for dep in deployments:
    metrics.append({
        'Metric Category': 'Distance',
        'Metric Name': 'Kilometers Driven',
        'Dimension': 'Per Deployment',
        'Date/Period': dep['deployment_date'],
        'Value': float(dep['kilometers_driven']),
        'Unit': 'km',
        'Reference': f"Deployment ID: {dep['deployment_id']}"
    })

# Per vehicle
vehicle_km = defaultdict(float)
for dep in deployments:
    vehicle_km[dep['vehicle_id']] += float(dep['kilometers_driven'])

for vehicle_id, km in vehicle_km.items():
    metrics.append({
        'Metric Category': 'Distance',
        'Metric Name': 'Kilometers Driven',
        'Dimension': 'Per Vehicle',
        'Date/Period': 'Dec 2025 - Jan 2026',
        'Value': round(km, 2),
        'Unit': 'km',
        'Reference': f"Vehicle ID: {vehicle_id}"
    })

# Per client location
client_km = defaultdict(float)
for dep in deployments:
    client_km[dep['client_location_id']] += float(dep['kilometers_driven'])

for client_loc_id, km in client_km.items():
    metrics.append({
        'Metric Category': 'Distance',
        'Metric Name': 'Kilometers Driven',
        'Dimension': 'Per Client Location',
        'Date/Period': 'Dec 2025 - Jan 2026',
        'Value': round(km, 2),
        'Unit': 'km',
        'Reference': f"Client Location ID: {client_loc_id}"
    })

# 3. Vehicle Utilization Rate
print("Calculating vehicle utilization...")
total_vehicles = len(vehicles)
active_vehicles = len(set(dep['vehicle_id'] for dep in deployments))
utilization_rate = (active_vehicles / total_vehicles) * 100

metrics.append({
    'Metric Category': 'Fleet Performance',
    'Metric Name': 'Vehicle Utilization Rate',
    'Dimension': 'Overall',
    'Date/Period': 'Dec 2025 - Jan 2026',
    'Value': round(utilization_rate, 2),
    'Unit': 'percentage',
    'Reference': f"{active_vehicles} active out of {total_vehicles} total"
})

# 4. Attendance Status
print("Calculating attendance metrics...")
attendance_by_date = defaultdict(lambda: {'present': 0})
for att in attendance:
    date = att['start_datetime'].split()[0]
    attendance_by_date[date]['present'] += 1

total_employees = len(employees)
for date, stats in sorted(attendance_by_date.items()):
    present = stats['present']
    absent = total_employees - present
    
    metrics.append({
        'Metric Category': 'Attendance',
        'Metric Name': 'Employees Present',
        'Dimension': 'Daily',
        'Date/Period': date,
        'Value': present,
        'Unit': 'count',
        'Reference': f"Out of {total_employees} total employees"
    })
    
    metrics.append({
        'Metric Category': 'Attendance',
        'Metric Name': 'Employees Absent',
        'Dimension': 'Daily',
        'Date/Period': date,
        'Value': absent,
        'Unit': 'count',
        'Reference': f"Out of {total_employees} total employees"
    })
    
    attendance_rate = (present / total_employees) * 100
    metrics.append({
        'Metric Category': 'Attendance',
        'Metric Name': 'Attendance Rate',
        'Dimension': 'Daily',
        'Date/Period': date,
        'Value': round(attendance_rate, 2),
        'Unit': 'percentage'
    })

# 5. On-time Deployment Rate
print("Calculating on-time deployment rate...")
on_time_count = 0
total_with_times = 0

for dep in deployments:
    if dep['start_time'] and dep['end_time']:
        total_with_times += 1
        start = datetime.strptime(dep['start_time'], '%Y-%m-%d %H:%M:%S')
        # Expected start time is before 9:00 AM
        if start.hour < 9:
            on_time_count += 1
        elif start.hour == 9 and start.minute <= 30:
            on_time_count += 1

if total_with_times > 0:
    on_time_rate = (on_time_count / total_with_times) * 100
    metrics.append({
        'Metric Category': 'Performance',
        'Metric Name': 'On-time Deployment Rate',
        'Dimension': 'Overall',
        'Date/Period': 'Dec 2025 - Jan 2026',
        'Value': round(on_time_rate, 2),
        'Unit': 'percentage',
        'Reference': f"{on_time_count} on-time out of {total_with_times} deployments"
    })

# 6. Reimbursement Amounts
print("Calculating reimbursement metrics...")
reimb_by_type = defaultdict(float)
for reimb in reimbursements:
    reimb_type = reimb['expense_type']
    amount = float(reimb['amount'])
    reimb_by_type[reimb_type] += amount

for reimb_type, total in reimb_by_type.items():
    metrics.append({
        'Metric Category': 'Expenses',
        'Metric Name': 'Reimbursement Amount',
        'Dimension': f'By Type - {reimb_type}',
        'Date/Period': 'Dec 2025 - Jan 2026',
        'Value': round(total, 2),
        'Unit': 'INR'
    })

total_reimbursement = sum(reimb_by_type.values())
metrics.append({
    'Metric Category': 'Expenses',
    'Metric Name': 'Total Reimbursement Amount',
    'Dimension': 'Overall',
    'Date/Period': 'Dec 2025 - Jan 2026',
    'Value': round(total_reimbursement, 2),
    'Unit': 'INR'
})

# 7. Client Locations Served
print("Calculating client locations...")
unique_client_locations = set(dep['client_location_id'] for dep in deployments)
metrics.append({
    'Metric Category': 'Coverage',
    'Metric Name': 'Client Locations Served',
    'Dimension': 'Unique Count',
    'Date/Period': 'Dec 2025 - Jan 2026',
    'Value': len(unique_client_locations),
    'Unit': 'count',
    'Reference': f"Location IDs: {', '.join(sorted(unique_client_locations))}"
})

# Client-wise deployment count
client_deployments = defaultdict(int)
for dep in deployments:
    client_deployments[dep['client_location_id']] += 1

for client_loc_id, count in sorted(client_deployments.items()):
    metrics.append({
        'Metric Category': 'Coverage',
        'Metric Name': 'Deployments per Client Location',
        'Dimension': 'Per Location',
        'Date/Period': 'Dec 2025 - Jan 2026',
        'Value': count,
        'Unit': 'count',
        'Reference': f"Client Location ID: {client_loc_id}"
    })

# 8. Team Lead/Manager Performance
print("Calculating team performance...")
# Team lead deployment counts
team_lead_deployments = defaultdict(int)
for dep in deployments:
    if dep['team_lead_id']:
        team_lead_deployments[dep['team_lead_id']] += 1

# Team sizes (count drivers under each team lead)
team_sizes = defaultdict(int)
for emp in employees:
    if emp['designation'] == 'Driver' and emp['team_leader_id']:
        team_sizes[emp['team_leader_id']] += 1

for team_lead_id, dep_count in sorted(team_lead_deployments.items()):
    team_lead_name = next((e['name'] for e in employees if e['emp_id'] == team_lead_id), 'Unknown')
    team_size = team_sizes.get(team_lead_id, 0)
    
    metrics.append({
        'Metric Category': 'Team Performance',
        'Metric Name': 'Team Lead Deployments',
        'Dimension': 'Per Team Lead',
        'Date/Period': 'Dec 2025 - Jan 2026',
        'Value': dep_count,
        'Unit': 'count',
        'Reference': f"Team Lead: {team_lead_name} (ID: {team_lead_id}), Team Size: {team_size}"
    })

# 9. Vehicle Status
print("Calculating vehicle status...")
status_counts = defaultdict(int)
for vehicle in vehicles:
    status_counts[vehicle['status']] += 1

for status, count in status_counts.items():
    percentage = (count / total_vehicles) * 100
    metrics.append({
        'Metric Category': 'Fleet Status',
        'Metric Name': 'Vehicle Count by Status',
        'Dimension': status,
        'Date/Period': 'Current',
        'Value': count,
        'Unit': 'count',
        'Reference': f"{round(percentage, 2)}% of fleet"
    })

# 10. Employee Turnover
print("Calculating employee turnover...")
active_employees = sum(1 for emp in employees if not emp['last_date'])
left_employees = sum(1 for emp in employees if emp['last_date'])

metrics.append({
    'Metric Category': 'HR Metrics',
    'Metric Name': 'Active Employees',
    'Dimension': 'Current',
    'Date/Period': 'Jan 2026',
    'Value': active_employees,
    'Unit': 'count'
})

metrics.append({
    'Metric Category': 'HR Metrics',
    'Metric Name': 'Employees Left',
    'Dimension': 'Historical',
    'Date/Period': 'All Time',
    'Value': left_employees,
    'Unit': 'count'
})

# Employees by designation
designation_counts = defaultdict(int)
for emp in employees:
    if not emp['last_date']:  # Only active employees
        designation_counts[emp['designation']] += 1

for designation, count in sorted(designation_counts.items()):
    metrics.append({
        'Metric Category': 'HR Metrics',
        'Metric Name': 'Employees by Designation',
        'Dimension': designation,
        'Date/Period': 'Current',
        'Value': count,
        'Unit': 'count'
    })

# Employee tenure (years of service)
current_date = datetime(2026, 1, 23)
for emp in employees:
    if not emp['last_date']:  # Active employees
        join_date = datetime.strptime(emp['joining_date'], '%Y-%m-%d')
        tenure_days = (current_date - join_date).days
        tenure_years = round(tenure_days / 365.25, 2)
        
        if emp['designation'] in ['Director', 'Op Manager', 'Area Manager', 'Team Lead']:
            metrics.append({
                'Metric Category': 'HR Metrics',
                'Metric Name': 'Employee Tenure',
                'Dimension': emp['designation'],
                'Date/Period': 'Current',
                'Value': tenure_years,
                'Unit': 'years',
                'Reference': f"{emp['name']} (ID: {emp['emp_id']})"
            })

# Write to CSV
print(f"\nWriting {len(metrics)} metrics to CSV...")
with open(OUTPUT_PATH, 'w', newline='') as f:
    fieldnames = ['Metric Category', 'Metric Name', 'Dimension', 'Date/Period', 'Value', 'Unit', 'Reference']
    writer = csv.DictWriter(f, fieldnames=fieldnames)
    writer.writeheader()
    
    for metric in metrics:
        # Fill missing reference field
        if 'Reference' not in metric:
            metric['Reference'] = ''
        writer.writerow(metric)

print(f"✅ Metrics file created: {OUTPUT_PATH}")
print(f"Total metrics calculated: {len(metrics)}")
print("\nMetric Categories:")
categories = {}
for m in metrics:
    cat = m['Metric Category']
    categories[cat] = categories.get(cat, 0) + 1
    
for cat, count in sorted(categories.items()):
    print(f"  - {cat}: {count} metrics")
