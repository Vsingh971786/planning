#!/usr/bin/env python3
"""
Generate SQL INSERT statements for Vehicles table from vehicles.csv
Handles missing VINs, date parsing, and foreign key lookups
"""

import csv
import re
from datetime import datetime
from typing import Dict, List, Optional

def parse_date(date_str: str) -> Optional[str]:
    """
    Convert various date formats to YYYY-MM-DD
    Handles: DD-MMM-YY, DD-Month-YY, empty values
    """
    if not date_str or not date_str.strip():
        return None
    
    date_str = date_str.strip()
    
    # Try DD-MMM-YY format (e.g., "30-Oct-25")
    try:
        dt = datetime.strptime(date_str, '%d-%b-%y')
        # Assume years 25-99 are 2025-2099
        if dt.year < 2000:
            dt = dt.replace(year=dt.year + 2000)
        return dt.strftime('%Y-%m-%d')
    except ValueError:
        pass
    
    # Try DD-Month-YY format (e.g., "29-November-26")
    try:
        dt = datetime.strptime(date_str, '%d-%B-%y')
        if dt.year < 2000:
            dt = dt.replace(year=dt.year + 2000)
        return dt.strftime('%Y-%m-%d')
    except ValueError:
        pass
    
    return None

def generate_synthetic_vin(vehicle_id: str, reg_no: str) -> str:
    """Generate synthetic VIN for vehicles with missing VIN"""
    # Use registration number as base for VIN
    return f"SYNTH-{reg_no}"

def normalize_ownership_mode(ownership: str) -> str:
    """Normalize ownership mode"""
    if not ownership:
        return 'Unknown'
    ownership = ownership.strip()
    if ownership == 'Leased':
        return 'Lease'
    return ownership

def map_status(status_text: str) -> str:
    """Map CSV status notes to enum values: Idle, Running, BreakDown"""
    if not status_text or status_text.strip() == '':
        return 'Idle'
    
    status_lower = status_text.lower()
    
    # Check for breakdown indicators
    breakdown_keywords = ['breakdown', 'accidental', 'service', 'police', 'damage']
    for keyword in breakdown_keywords:
        if keyword in status_lower:
            return 'BreakDown'
    
    # Default to Idle
    return 'Idle'

def get_location_mapping() -> Dict[str, int]:
    """Map location names from CSV to location IDs"""
    return {
        'NAJAFGARH': 7,
        'KIRTI NAGAR': 5,
        'BADLI': 6,
        'SULTANPURI': 13,
        'AALI PARKING': 12,
        'GREATER NOIDA': 14,
        'GGN': 18,  # GGN SEC 12
        'GGN PARKING': 20,
        'RANGPURI': 16,
        'MANDOLI': 17,
        'AALI': 12,  # Alias for AALI PARKING
        'LADOSARAI': 1,
        'OKHLA': 2,
        'BALLABGARH': 3,
        'FARIDABAD': 4,
    }

def get_team_leader_mapping() -> Dict[str, str]:
    """
    Map team leader names to employee lookup queries
    Returns SQL subquery fragments
    """
    return {
        'Abhishek': "SELECT id FROM Employees WHERE name LIKE '%ABHISHEK%' AND designation = 'Team Lead' LIMIT 1",
        'Prithvi': "SELECT id FROM Employees WHERE emp_code = 'TiD-045'",
        'Rahul Yadav': "SELECT id FROM Employees WHERE emp_code = 'TiD-048'",
        'Samay Singh': "SELECT id FROM Employees WHERE emp_code = 'TiD-050'",
        'Santosh': "SELECT id FROM Employees WHERE emp_code = 'TiD-051'",
        'Sourav': "SELECT id FROM Employees WHERE emp_code = 'TiD-049'",
        'Dharmedra': "SELECT id FROM Employees WHERE emp_code = 'TiD-046'",
        'Rahul Chouhan': "SELECT id FROM Employees WHERE emp_code = 'TiD-047'",
        'Vendor Operated': None,  # No handler for vendor operated vehicles
    }

def sql_escape(value: Optional[str]) -> str:
    """Escape single quotes for SQL or return NULL"""
    if value is None or value == '':
        return 'NULL'
    escaped = value.replace("'", "''")
    return f"'{escaped}'"

def sql_value(value: Optional[str]) -> str:
    """Return SQL value or NULL"""
    if value is None or value == '':
        return 'NULL'
    return value

def read_vehicles(csv_path: str) -> List[Dict]:
    """Read and parse vehicles.csv"""
    vehicles = []
    with open(csv_path, 'r', encoding='utf-8') as f:
        reader = csv.DictReader(f)
        for row in reader:
            vehicles.append(row)
    return vehicles

def generate_insert_statement(vehicle: Dict, location_map: Dict[str, int], 
                              tl_map: Dict[str, str]) -> str:
    """Generate INSERT statement for a single vehicle"""
    
    # Extract and clean data
    vehicle_id = vehicle['vehicle_id'].strip()
    vin_id = vehicle['vehicle_vin_id'].strip() if vehicle['vehicle_vin_id'].strip() else None
    reg_no = vehicle['reg_no'].strip()
    model_oem = vehicle['model_oem'].strip() if vehicle['model_oem'].strip() else None
    ownership = normalize_ownership_mode(vehicle['ownership_mode (Lease/Owned)'])
    status_text = vehicle['status (running/standby/breakdown)'].strip()
    status = map_status(status_text)
    size = vehicle['size'].strip() if vehicle['size'].strip() else None
    insurance_date = parse_date(vehicle['insurance_renewal_date'])
    rc_date = parse_date(vehicle['rc_renewal_date'])
    location_name = vehicle['current_location_id'].strip()
    finance_partner = vehicle['Finance partner'].strip() if vehicle['Finance partner'].strip() else None
    allocated_tl = vehicle['Allocated TL'].strip()
    
    # Generate synthetic VIN if missing
    if not vin_id:
        vin_id = generate_synthetic_vin(vehicle_id, reg_no)
    
    # Get location ID
    location_id = location_map.get(location_name)
    if location_id:
        location_id_sql = str(location_id)
    else:
        location_id_sql = 'NULL'
    
    # Get handler employee ID query
    handler_query = tl_map.get(allocated_tl)
    if handler_query:
        handler_sql = f"({handler_query})"
    else:
        handler_sql = 'NULL'
    
    # Determine if vendor operated
    is_vendor_operated = ownership == 'Vendor Operated' or allocated_tl == 'Vendor Operated'
    vendor_id_sql = 'NULL'  # TODO: Map to actual vendors if needed
    
    # Build INSERT statement with proper date quoting
    insurance_sql = sql_escape(insurance_date) if insurance_date else 'NULL'
    rc_sql = sql_escape(rc_date) if rc_date else 'NULL'
    
    sql = f"""INSERT INTO Vehicles (vin_id, reg_no, model_oem, ownership_mode, status, length, finance_partner, insurance_renewal_date, rc_renewal_date, location_id, handler_emp_id, vendor_id)
VALUES ({sql_escape(vin_id)}, {sql_escape(reg_no)}, {sql_escape(model_oem)}, {sql_escape(ownership)}, '{status}', {sql_value(size)}, {sql_escape(finance_partner)}, {insurance_sql}, {rc_sql}, {location_id_sql}, {handler_sql}, {vendor_id_sql});"""
    
    return sql

def generate_sql(vehicles: List[Dict], location_map: Dict[str, int], 
                 tl_map: Dict[str, str]) -> str:
    """Generate complete SQL file"""
    
    sql_lines = []
    sql_lines.append("-- Insert statements for Vehicles table")
    sql_lines.append("-- Generated from vehicles.csv")
    sql_lines.append(f"-- Total vehicles: {len(vehicles)}")
    sql_lines.append("-- Note: Synthetic VINs generated for vehicles with missing VIN IDs (prefixed with SYNTH-)")
    sql_lines.append("")
    
    # Group by ownership type
    regular_vehicles = []
    vendor_vehicles = []
    
    for vehicle in vehicles:
        ownership = vehicle['ownership_mode (Lease/Owned)'].strip()
        allocated_tl = vehicle['Allocated TL'].strip()
        
        if ownership == 'Vendor Operated' or allocated_tl == 'Vendor Operated':
            vendor_vehicles.append(vehicle)
        else:
            regular_vehicles.append(vehicle)
    
    # Generate regular vehicles first
    if regular_vehicles:
        sql_lines.append(f"-- Regular Vehicles: {len(regular_vehicles)}")
        sql_lines.append("")
        for vehicle in regular_vehicles:
            sql_lines.append(generate_insert_statement(vehicle, location_map, tl_map))
        sql_lines.append("")
    
    # Generate vendor operated vehicles
    if vendor_vehicles:
        sql_lines.append(f"-- Vendor Operated Vehicles: {len(vendor_vehicles)}")
        sql_lines.append("")
        for vehicle in vendor_vehicles:
            sql_lines.append(generate_insert_statement(vehicle, location_map, tl_map))
        sql_lines.append("")
    
    return '\n'.join(sql_lines)

def main():
    """Main execution function"""
    # File paths
    csv_path = '/Users/vijaysingh/Documents/work/ewego/data/input/vehicles.csv'
    output_path = '/Users/vijaysingh/Documents/work/ewego/data/output/vehicles.sql'
    
    # Read vehicles
    print(f"Reading vehicles from {csv_path}")
    vehicles = read_vehicles(csv_path)
    print(f"Found {len(vehicles)} vehicles")
    
    # Get mappings
    location_map = get_location_mapping()
    tl_map = get_team_leader_mapping()
    
    # Generate SQL
    print("Generating SQL INSERT statements...")
    sql_content = generate_sql(vehicles, location_map, tl_map)
    
    # Write output
    with open(output_path, 'w', encoding='utf-8') as f:
        f.write(sql_content)
    
    print(f"SQL file generated successfully: {output_path}")
    print(f"Total INSERT statements: {len(vehicles)}")
    
    # Report statistics
    synthetic_vins = sum(1 for v in vehicles if not v['vehicle_vin_id'].strip())
    print(f"Synthetic VINs generated: {synthetic_vins}")

if __name__ == '__main__':
    main()
