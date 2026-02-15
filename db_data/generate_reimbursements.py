#!/usr/bin/env python3
"""
Generate realistic reimbursement data for vehicles for the past 6 months
"""
import random
from datetime import datetime, timedelta
from decimal import Decimal

# Date range: Past 6 months (August 2025 to January 2026)
end_date = datetime(2026, 1, 29)
start_date = datetime(2025, 8, 1)

# Vehicle IDs from vehicle.csv (83-177)
# Exclude vendor-operated vehicles (165-177) as they might have different reimbursement patterns
company_leased_vehicles = list(range(83, 165))

# Vehicles in breakdown - might have more puncture/repair expenses
breakdown_vehicles = [97, 114, 153]

# Expense types with realistic amount ranges (in INR)
expense_types = {
    'Toll': (50, 500),      # Toll charges vary by route
    'Puncture': (300, 1500), # Tire repair/replacement costs
    'Other': (100, 2000)     # Misc expenses (parking, cleaning, minor repairs)
}

# Frequency of expenses per vehicle per month
# Toll: more frequent (5-15 per month for active vehicles)
# Puncture: rare (0-2 per month)
# Other: occasional (1-5 per month)

def generate_amount(expense_type):
    """Generate realistic amounts based on expense type"""
    min_amt, max_amt = expense_types[expense_type]
    
    if expense_type == 'Toll':
        # Toll amounts are often in specific increments
        base_amounts = [50, 75, 100, 150, 200, 250, 300, 350, 400, 450, 500]
        return Decimal(str(random.choice(base_amounts)))
    elif expense_type == 'Puncture':
        # Puncture costs vary but tend to cluster around certain values
        return Decimal(str(random.randint(min_amt, max_amt)))
    else:  # Other
        # Other expenses are more varied
        return Decimal(str(random.randint(min_amt, max_amt)))

def generate_reimbursements():
    """Generate reimbursement records for all vehicles over 6 months"""
    reimbursements = []
    reimbursement_id = 1
    
    # Generate for each month
    current_date = start_date
    
    while current_date <= end_date:
        month_end = current_date.replace(day=1) + timedelta(days=32)
        month_end = month_end.replace(day=1) - timedelta(days=1)
        if month_end > end_date:
            month_end = end_date
        
        # Process each vehicle
        for vehicle_id in company_leased_vehicles:
            # Determine if vehicle was active this month (80% chance)
            if random.random() > 0.8:
                continue
            
            # Special handling for breakdown vehicles - more repairs
            is_breakdown = vehicle_id in breakdown_vehicles
            
            # Generate toll expenses (frequent)
            num_tolls = random.randint(3, 12) if not is_breakdown else random.randint(1, 5)
            for _ in range(num_tolls):
                expense_date = current_date + timedelta(days=random.randint(0, (month_end - current_date).days))
                amount = generate_amount('Toll')
                reimbursements.append({
                    'id': reimbursement_id,
                    'vehicle_id': vehicle_id,
                    'amount': amount,
                    'expense_date': expense_date.strftime('%Y-%m-%d'),
                    'expense_type': 'Toll'
                })
                reimbursement_id += 1
            
            # Generate puncture expenses (rare, but more frequent for breakdown vehicles)
            puncture_chance = 0.4 if is_breakdown else 0.15
            if random.random() < puncture_chance:
                num_punctures = random.randint(1, 2) if is_breakdown else 1
                for _ in range(num_punctures):
                    expense_date = current_date + timedelta(days=random.randint(0, (month_end - current_date).days))
                    amount = generate_amount('Puncture')
                    reimbursements.append({
                        'id': reimbursement_id,
                        'vehicle_id': vehicle_id,
                        'amount': amount,
                        'expense_date': expense_date.strftime('%Y-%m-%d'),
                        'expense_type': 'Puncture'
                    })
                    reimbursement_id += 1
            
            # Generate other expenses (occasional)
            num_other = random.randint(1, 4) if not is_breakdown else random.randint(2, 6)
            for _ in range(num_other):
                expense_date = current_date + timedelta(days=random.randint(0, (month_end - current_date).days))
                amount = generate_amount('Other')
                reimbursements.append({
                    'id': reimbursement_id,
                    'vehicle_id': vehicle_id,
                    'amount': amount,
                    'expense_date': expense_date.strftime('%Y-%m-%d'),
                    'expense_type': 'Other'
                })
                reimbursement_id += 1
        
        # Move to next month
        current_date = month_end + timedelta(days=1)
    
    return reimbursements

def write_sql_file(reimbursements, filename='reimbursements.sql'):
    """Write reimbursements to SQL file"""
    with open(filename, 'w') as f:
        f.write("-- Reimbursement Data for Past 6 Months (August 2025 - January 2026)\n")
        f.write(f"-- Generated on: {datetime.now().strftime('%Y-%m-%d %H:%M:%S')}\n")
        f.write(f"-- Total Records: {len(reimbursements)}\n\n")
        
        # Sort by expense_date for better readability
        reimbursements.sort(key=lambda x: x['expense_date'])
        
        f.write("INSERT INTO Reimbursements (vehicle_id, amount, expense_date, expense_type) VALUES\n")
        
        for i, r in enumerate(reimbursements):
            comma = ',' if i < len(reimbursements) - 1 else ';'
            f.write(f"({r['vehicle_id']}, {r['amount']}, '{r['expense_date']}', '{r['expense_type']}'){comma}\n")
        
        f.write("\n-- End of reimbursement data\n")

def main():
    """Main function to generate and save reimbursement data"""
    print("Generating reimbursement data for past 6 months...")
    print(f"Date range: {start_date.strftime('%Y-%m-%d')} to {end_date.strftime('%Y-%m-%d')}")
    print(f"Vehicles: {len(company_leased_vehicles)} company/leased vehicles")
    
    reimbursements = generate_reimbursements()
    
    print(f"\nGenerated {len(reimbursements)} reimbursement records")
    
    # Statistics
    toll_count = sum(1 for r in reimbursements if r['expense_type'] == 'Toll')
    puncture_count = sum(1 for r in reimbursements if r['expense_type'] == 'Puncture')
    other_count = sum(1 for r in reimbursements if r['expense_type'] == 'Other')
    
    total_amount = sum(r['amount'] for r in reimbursements)
    
    print(f"\nBreakdown by expense type:")
    print(f"  - Toll: {toll_count} records")
    print(f"  - Puncture: {puncture_count} records")
    print(f"  - Other: {other_count} records")
    print(f"\nTotal reimbursement amount: ₹{total_amount:,.2f}")
    
    # Write to SQL file
    write_sql_file(reimbursements)
    print(f"\nSQL file saved as: reimbursements.sql")

if __name__ == '__main__':
    main()
