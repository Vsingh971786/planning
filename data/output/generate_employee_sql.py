#!/usr/bin/env python3
"""
Generate SQL INSERT statements for Employees table from employees.csv
Handles hierarchical dependencies and data transformations
"""

import csv
from datetime import datetime
from typing import Dict, List, Optional, Tuple

def clean_name(name: str) -> str:
    """Remove extra whitespace from names"""
    return name.strip() if name else ''

def clean_contact(contact: str) -> str:
    """Clean contact numbers - remove spaces"""
    return contact.replace(' ', '').strip() if contact else ''

def parse_date(date_str: str) -> Optional[str]:
    """Convert DD/MM/YYYY or DD/MM/YY to YYYY-MM-DD"""
    if not date_str or not date_str.strip():
        return None
    
    date_str = date_str.strip()
    try:
        # Try DD/MM/YYYY
        if len(date_str) == 10:
            dt = datetime.strptime(date_str, '%d/%m/%Y')
        # Try DD/MM/YY
        elif len(date_str) == 8:
            dt = datetime.strptime(date_str, '%d/%m/%y')
        else:
            return None
        return dt.strftime('%Y-%m-%d')
    except ValueError:
        return None

def normalize_designation(designation: str) -> str:
    """Normalize designation to match Designations table"""
    designation = designation.strip()
    mapping = {
        'Team Leader': 'Team Lead',
        'Operation Head': 'Op Manager',
        'Mail man': 'Mail Man',
        'Maintenance incharge': 'Maintenance Incharge'
    }
    return mapping.get(designation, designation)

def derive_employee_type(name: str) -> str:
    """Derive employee type from name"""
    if '(VENDOR)' in name.upper() or 'VENDOR' in name.upper():
        return 'Contract'
    return 'FullTime'

def derive_status(verification: str, joining_date_str: str) -> str:
    """Derive employee status"""
    if verification and verification.strip().lower() == 'done':
        return 'Active'
    elif verification and verification.strip().lower() == 'not done':
        return 'VerificationPending'
    
    # Check if new employee (joined within last 7 days)
    if joining_date_str:
        try:
            joining_date = datetime.strptime(joining_date_str, '%Y-%m-%d')
            current_date = datetime(2026, 1, 29)  # Current date from context
            days_since_joining = (current_date - joining_date).days
            if days_since_joining <= 7:
                return 'New'
        except:
            pass
    
    return 'Active'

def sql_escape(value: Optional[str]) -> str:
    """Escape single quotes for SQL"""
    if value is None or value == '':
        return 'NULL'
    # Escape single quotes
    escaped = value.replace("'", "''")
    return f"'{escaped}'"

def read_employees(csv_path: str) -> List[Dict]:
    """Read and parse employees.csv"""
    employees = []
    with open(csv_path, 'r', encoding='utf-8') as f:
        reader = csv.DictReader(f)
        for row in reader:
            employees.append(row)
    return employees

def build_hierarchy(employees: List[Dict]) -> Tuple[List[List[Dict]], Dict[str, int]]:
    """
    Build employee hierarchy and return insertion order levels
    Returns: (levels, emp_code_to_level_map)
    """
    # Map emp_code to employee data
    emp_map = {emp['emp_id'].strip(): emp for emp in employees}
    
    # Track which level each employee belongs to
    emp_levels = {}
    
    # Level 0: No manager and no team leader (root)
    level_0 = []
    for emp in employees:
        emp_id = emp['emp_id'].strip()
        manager = emp['manager_id'].strip() if emp['manager_id'] else ''
        team_leader = emp['team_leader_id'].strip() if emp['team_leader_id'] else ''
        
        if not manager and not team_leader:
            level_0.append(emp)
            emp_levels[emp_id] = 0
    
    levels = [level_0]
    current_level = 0
    
    # Build subsequent levels
    while True:
        next_level = []
        for emp in employees:
            emp_id = emp['emp_id'].strip()
            if emp_id in emp_levels:
                continue  # Already assigned
            
            manager = emp['manager_id'].strip() if emp['manager_id'] else ''
            team_leader = emp['team_leader_id'].strip() if emp['team_leader_id'] else ''
            
            # Check if all dependencies are satisfied
            dependencies_met = True
            if manager and manager not in emp_levels:
                dependencies_met = False
            if team_leader and team_leader not in emp_levels:
                dependencies_met = False
            
            if dependencies_met:
                next_level.append(emp)
                emp_levels[emp_id] = current_level + 1
        
        if not next_level:
            break
        
        levels.append(next_level)
        current_level += 1
    
    return levels, emp_levels

def generate_insert_statement(emp: Dict, emp_code_map: Dict[str, str]) -> str:
    """Generate INSERT statement for a single employee"""
    emp_code = emp['emp_id'].strip()
    name = clean_name(emp['name'])
    contact = clean_contact(emp['contact'])
    address = emp['address'].strip() if emp['address'] else ''
    joining_date = parse_date(emp['joining_date'])
    last_date = parse_date(emp['last_date'])
    designation = normalize_designation(emp['designation'])
    verification = emp['document_verification']
    
    # Derive fields
    employee_type = derive_employee_type(name)
    status = derive_status(verification, joining_date)
    
    # Handle foreign keys - use subquery to lookup IDs
    team_leader_id = emp['team_leader_id'].strip() if emp['team_leader_id'] else ''
    manager_id = emp['manager_id'].strip() if emp['manager_id'] else ''
    
    if team_leader_id:
        team_leader_sql = f"(SELECT id FROM Employees WHERE emp_code = '{team_leader_id}')"
    else:
        team_leader_sql = 'NULL'
    
    if manager_id:
        manager_sql = f"(SELECT id FROM Employees WHERE emp_code = '{manager_id}')"
    else:
        manager_sql = 'NULL'
    
    # Build INSERT statement
    insert = f"""INSERT INTO Employees (emp_code, name, contact, address, joining_date, last_date, status, employee_type, designation, team_leader_id, manager_id, verification_status)
VALUES ({sql_escape(emp_code)}, {sql_escape(name)}, {sql_escape(contact)}, {sql_escape(address)}, {sql_escape(joining_date)}, {sql_escape(last_date)}, '{status}', '{employee_type}', {sql_escape(designation)}, {team_leader_sql}, {manager_sql}, {sql_escape(verification)});"""
    
    return insert

def main():
    csv_path = '/Users/vijaysingh/Documents/work/ewego/data/input/employees.csv'
    output_path = '/Users/vijaysingh/Documents/work/ewego/data/output/employees.sql'
    
    # Read employees
    print("Reading employees.csv...")
    employees = read_employees(csv_path)
    print(f"Found {len(employees)} employees")
    
    # Build hierarchy
    print("\nBuilding employee hierarchy...")
    levels, emp_levels = build_hierarchy(employees)
    print(f"Created {len(levels)} hierarchical levels:")
    for i, level in enumerate(levels):
        print(f"  Level {i}: {len(level)} employees")
    
    # Generate SQL
    print("\nGenerating SQL INSERT statements...")
    
    with open(output_path, 'w', encoding='utf-8') as f:
        f.write("-- Insert statements for Employees table\n")
        f.write("-- Generated from employees.csv\n")
        f.write(f"-- Total employees: {len(employees)}\n")
        f.write("-- Insertion order respects hierarchical dependencies\n\n")
        
        # Track emp_code to ID mapping (for reference)
        emp_code_map = {}
        
        # Insert level by level
        for level_num, level in enumerate(levels):
            f.write(f"\n-- Level {level_num}: {len(level)} employees\n")
            f.write(f"-- These employees have all their dependencies already inserted\n\n")
            
            for emp in level:
                insert_stmt = generate_insert_statement(emp, emp_code_map)
                f.write(insert_stmt + "\n\n")
                
                emp_code_map[emp['emp_id'].strip()] = f"id_{emp['emp_id'].strip()}"
    
    print(f"\nSQL file generated: {output_path}")
    print(f"Total INSERT statements: {len(employees)}")
    
    # Generate summary report
    print("\n=== DATA QUALITY SUMMARY ===")
    
    missing_contact = sum(1 for emp in employees if not emp['contact'].strip())
    missing_address = sum(1 for emp in employees if not emp['address'].strip())
    missing_verification = sum(1 for emp in employees if not emp['document_verification'].strip())
    
    print(f"Employees with missing contact: {missing_contact}")
    print(f"Employees with missing address: {missing_address}")
    print(f"Employees with missing verification status: {missing_verification}")
    
    # Designation breakdown
    designations = {}
    for emp in employees:
        des = normalize_designation(emp['designation'])
        designations[des] = designations.get(des, 0) + 1
    
    print("\n=== DESIGNATION BREAKDOWN ===")
    for des, count in sorted(designations.items()):
        print(f"{des}: {count}")
    
    # Employee type breakdown
    contract_count = sum(1 for emp in employees if derive_employee_type(emp['name']) == 'Contract')
    fulltime_count = len(employees) - contract_count
    print("\n=== EMPLOYEE TYPE ===")
    print(f"FullTime: {fulltime_count}")
    print(f"Contract: {contract_count}")

if __name__ == '__main__':
    main()
