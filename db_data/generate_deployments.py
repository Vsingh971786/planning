#!/usr/bin/env python3
"""
Generate realistic deployment data for the past 6 months
"""
import random
from datetime import datetime, timedelta
from collections import defaultdict

# Date range: Past 6 months (August 2025 to January 2026)
end_date = datetime(2026, 1, 29)
start_date = end_date - timedelta(days=180)

# Driver IDs based on employees.csv (designation = 'Driver')
drivers = [
    12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30,
    31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49,
    50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 63, 64, 65, 66, 67, 68, 69, 70, 71,
    72, 73, 74, 75, 76
]

# Active drivers (those with 'Active' status in employees.csv)
active_drivers = [12, 15, 24, 26, 27, 31, 33, 42, 47, 53, 56, 57, 60]

# Team leads who can supervise deployments
team_leads = [5, 6, 7, 8, 9, 10, 11]

# Vehicle IDs from vehicles.csv (83-177)
vehicles = list(range(83, 178))

# Vehicles in breakdown status - these should have fewer deployments
breakdown_vehicles = [97, 114, 153]

# Client IDs (1-10)
clients = list(range(1, 11))

# Deployment types
deployment_types = ['Regular', 'Adhoc']

# Track vehicle assignments to avoid conflicts
vehicle_schedule = defaultdict(set)  # {vehicle_id: set of dates}
driver_schedule = defaultdict(set)   # {driver_id: set of dates}

def generate_deployment_time(date, is_regular=True):
    """Generate realistic start and end times for deployments"""
    if is_regular:
        # Regular deployments: typically 8-10 hour shifts
        start_hour = random.choice([6, 7, 8, 9])
        start_minute = random.choice([0, 15, 30])
        duration_hours = random.randint(7, 10)
    else:
        # Adhoc deployments: more variable timing
        start_hour = random.randint(6, 14)
        start_minute = random.choice([0, 15, 30, 45])
        duration_hours = random.randint(4, 8)
    
    start_time = datetime.combine(date, datetime.min.time()) + timedelta(hours=start_hour, minutes=start_minute)
    end_time = start_time + timedelta(hours=duration_hours, minutes=random.randint(0, 45))
    
    return start_time, end_time

def generate_kilometers(deployment_type, duration_hours):
    """Generate realistic kilometers based on deployment type and duration"""
    if deployment_type == 'Regular':
        # Regular deployments: 40-120 km per day
        base_km = 60
        km = base_km + random.randint(-20, 60)
    else:
        # Adhoc: more variable
        km = random.randint(25, 100)
    
    # Add some variation based on duration
    km = km * (duration_hours / 8.0)
    
    return round(km + random.uniform(-5, 10), 2)

def generate_client_ref_id(client_id, date):
    """Generate realistic client reference IDs"""
    prefixes = {
        1: 'AMZ',     # Amazon
        2: 'FLP',     # Flipkart
        3: 'DEL',     # Delhivery
        4: 'BDT',     # Blue Dart
        5: 'BGB',     # BigBasket
        6: 'ZOM',     # Zomato
        7: 'SWG',     # Swiggy
        8: 'SFX',     # Shadowfax
        9: 'ECM',     # Ecom Express
        10: 'XPB',    # XpressBees
    }
    
    prefix = prefixes.get(client_id, 'CLT')
    date_str = date.strftime('%Y%m%d')
    random_num = random.randint(1000, 9999)
    
    return f"{prefix}-{date_str}-{random_num}"

def should_deploy_on_date(date, driver_id, vehicle_id):
    """Determine if a deployment should happen on this date"""
    # Weekends: 40% chance (reduced activity)
    if date.weekday() >= 5:
        if random.random() > 0.4:
            return False
    
    # Check if vehicle is in breakdown (20% deployment rate)
    if vehicle_id in breakdown_vehicles:
        if random.random() > 0.2:
            return False
    
    # Check if driver/vehicle already deployed on this date
    if date in driver_schedule[driver_id] or date in vehicle_schedule[vehicle_id]:
        return False
    
    # Active drivers have 85% deployment rate, others have 30%
    if driver_id in active_drivers:
        return random.random() < 0.85
    else:
        return random.random() < 0.30
    
    return True

# Generate deployments
deployments = []
deployment_id = 1

current_date = start_date
while current_date <= end_date:
    # Determine how many deployments for this day (varies by day of week)
    if current_date.weekday() < 5:  # Weekday
        num_deployments = random.randint(25, 45)
    else:  # Weekend
        num_deployments = random.randint(10, 20)
    
    daily_deployments = 0
    attempts = 0
    max_attempts = 200
    
    while daily_deployments < num_deployments and attempts < max_attempts:
        attempts += 1
        
        # Select random driver and vehicle
        driver_id = random.choice(drivers)
        vehicle_id = random.choice(vehicles)
        
        # Check if deployment should happen
        if not should_deploy_on_date(current_date, driver_id, vehicle_id):
            continue
        
        # Select deployment type (80% Regular, 20% Adhoc)
        deployment_type = 'Regular' if random.random() < 0.8 else 'Adhoc'
        
        # Generate times
        start_time, end_time = generate_deployment_time(current_date, deployment_type == 'Regular')
        duration_hours = (end_time - start_time).total_seconds() / 3600
        
        # Generate kilometers
        kilometers = generate_kilometers(deployment_type, duration_hours)
        
        # Select client and team lead
        client_id = random.choice(clients)
        team_lead_id = random.choice(team_leads)
        
        # Generate client reference
        client_ref = generate_client_ref_id(client_id, current_date)
        
        # Optional comments (20% of deployments have comments)
        comments = None
        if random.random() < 0.2:
            comment_options = [
                'On-time delivery',
                'Delayed due to traffic',
                'Extra stops requested',
                'Customer satisfaction high',
                'Route optimized',
                'Minor delay at pickup',
                'Completed ahead of schedule',
                'Multiple delivery points',
                'Express delivery',
                'Standard route'
            ]
            comments = random.choice(comment_options)
        
        # Create deployment record
        deployment = {
            'id': deployment_id,
            'driver_id': driver_id,
            'vehicle_id': vehicle_id,
            'client_id': client_id,
            'date': current_date.strftime('%Y-%m-%d'),
            'kilometers_driven': kilometers,
            'team_lead_id': team_lead_id,
            'deployment_type': deployment_type,
            'client_ref_id': client_ref,
            'comments': comments,
            'start_time': start_time.strftime('%Y-%m-%d %H:%M:%S'),
            'end_time': end_time.strftime('%Y-%m-%d %H:%M:%S')
        }
        
        deployments.append(deployment)
        
        # Mark as deployed
        vehicle_schedule[vehicle_id].add(current_date)
        driver_schedule[driver_id].add(current_date)
        
        deployment_id += 1
        daily_deployments += 1
    
    current_date += timedelta(days=1)

# Generate SQL file
output_file = '/Users/vijaysingh/Documents/work/ewego/db_data/deployments.sql'

with open(output_file, 'w') as f:
    f.write("-- Deployments Data\n")
    f.write(f"-- Generated on {datetime.now().strftime('%Y-%m-%d %H:%M:%S')}\n")
    f.write(f"-- Period: {start_date.strftime('%Y-%m-%d')} to {end_date.strftime('%Y-%m-%d')}\n")
    f.write(f"-- Total Deployments: {len(deployments)}\n\n")
    
    # Write in batches of 50 for readability
    batch_size = 50
    for i in range(0, len(deployments), batch_size):
        batch = deployments[i:i+batch_size]
        
        f.write("INSERT INTO Deployments (id, driver_id, vehicle_id, client_id, date, kilometers_driven, team_lead_id, deployment_type, client_ref_id, comments, start_time, end_time) VALUES\n")
        
        for j, dep in enumerate(batch):
            comments_str = f"'{dep['comments']}'" if dep['comments'] else 'NULL'
            
            values = f"({dep['id']}, {dep['driver_id']}, {dep['vehicle_id']}, {dep['client_id']}, '{dep['date']}', {dep['kilometers_driven']}, {dep['team_lead_id']}, '{dep['deployment_type']}', '{dep['client_ref_id']}', {comments_str}, '{dep['start_time']}', '{dep['end_time']}')"
            
            if j < len(batch) - 1:
                f.write(f"{values},\n")
            else:
                f.write(f"{values};\n\n")

print(f"✓ Generated {len(deployments)} deployment records")
print(f"✓ Date range: {start_date.strftime('%Y-%m-%d')} to {end_date.strftime('%Y-%m-%d')}")
print(f"✓ Output file: {output_file}")

# Print some statistics
print("\n=== Statistics ===")
print(f"Total deployments: {len(deployments)}")
print(f"Average per day: {len(deployments) / 181:.1f}")
regular_count = sum(1 for d in deployments if d['deployment_type'] == 'Regular')
adhoc_count = len(deployments) - regular_count
print(f"Regular deployments: {regular_count} ({regular_count/len(deployments)*100:.1f}%)")
print(f"Adhoc deployments: {adhoc_count} ({adhoc_count/len(deployments)*100:.1f}%)")
total_km = sum(d['kilometers_driven'] for d in deployments)
print(f"Total kilometers: {total_km:,.0f} km")
print(f"Average per deployment: {total_km/len(deployments):.1f} km")
