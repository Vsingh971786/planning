#!/bin/bash
# Generate Mock Data CSV files
# These can be opened in Excel and saved as Mock_Data01.xlsx

OUTPUT_DIR="/Users/vijaysingh/Documents/work/ewego/tasks/dashboard/mock_data_csv"
mkdir -p "$OUTPUT_DIR"

echo "🚀 Generating Mock Data CSV Files..."
echo "=" | tr '=' '=' | head -c 60 && echo

# ============================================================================
# 1. LOCATIONS
# ============================================================================
cat > "$OUTPUT_DIR/Locations.csv" << 'EOF'
location_id,title,address,pincode,location_type
1,Lado Sarai Parking,"Lado Sarai, Mehrauli",110030,Parking
2,Okhla Industrial Parking,Okhla Phase 2,110020,Parking
3,Faridabad Sector 12 Parking,"Sector 12, Faridabad",121007,Parking
4,Kirti Nagar Parking,Kirti Nagar Industrial Area,110015,Parking
5,Badli Parking,"Badli, Outer Ring Road",110042,Parking
6,Najafgarh Parking,Najafgarh Road,110043,Parking
7,Baderpur Parking,Baderpur Border,110044,Parking
8,Dwarka RTS Parking,"Sector 22, Dwarka",110075,Parking
9,Burari Parking,Burari Crossing,110084,Parking
10,Ballabgarh Parking,"Ballabgarh, Faridabad",121004,Parking
11,Lado Sarai Hub,Lado Sarai Main Road,110030,Delivery Hub
12,Okhla Hub,Okhla Phase 3 Industrial Area,110020,Delivery Hub
13,Faridabad Hub,"Sector 25, Faridabad",121004,Delivery Hub
14,Kirti Nagar Hub,"Kirti Nagar, District Centre",110015,Delivery Hub
15,Badli Hub,Badli Industrial Area,110042,Delivery Hub
16,Najafgarh Hub,Najafgarh Central,110043,Delivery Hub
17,Dwarka Hub,"Sector 18, Dwarka",110078,Delivery Hub
18,Burari Hub,Burari GT Road,110084,Delivery Hub
19,Amazon Warehouse Okhla,Okhla Phase 1,110020,Destination Hub
20,Flipkart Hub Faridabad,"Sector 30, Faridabad",121003,Destination Hub
21,Delhivery Center Lado Sarai,Lado Sarai,110030,Destination Hub
22,Blue Dart Hub Kirti Nagar,Kirti Nagar,110015,Destination Hub
23,Shahpur Jat Warehouse,Shahpur Jat,110049,Destination Hub
24,BigBasket Hub Dwarka,"Sector 21, Dwarka",110077,Destination Hub
25,Zomato Hub Badli,Badli,110042,Destination Hub
EOF

echo "✅ Locations.csv created (25 records)"

# ============================================================================
# 2. EMPLOYEES (First 20 rows as sample)
# ============================================================================
cat > "$OUTPUT_DIR/Employees.csv" << 'EOF'
emp_id,name,contact,address,joining_date,last_date,designation,team_leader_id,manager_id
1,Rajesh Kumar,9811111111,Delhi,2020-01-15,,Director,,
2,Amit Singh,9811111112,Delhi,2020-03-01,,Op Manager,,1
3,Priya Sharma,9811111113,Delhi,2020-04-15,,Op Manager,,1
4,Vikram Verma,9811111114,Delhi,2021-01-10,,Area Manager,,2
5,Neha Gupta,9811111115,Delhi,2021-02-20,,Area Manager,,2
6,Suresh Yadav,9811111116,Faridabad,2021-03-15,,Area Manager,,3
7,Anjali Mehta,9811111117,Delhi,2021-05-01,,Area Manager,,3
8,Rahul Kumar,9811111118,Delhi,2022-01-10,,Team Lead,,4
9,Sanjay Kumar,9811111119,Delhi,2022-02-01,,Team Lead,,4
10,Sameer Khan,9811111120,Faridabad,2022-03-15,,Team Lead,,5
11,Neeraj Kumar,9811111121,Delhi,2022-04-01,,Team Lead,,5
12,Suraj Pal,9811111122,Delhi,2022-05-10,,Team Lead,,6
13,Nitin Sharma,9811111123,Delhi,2022-06-15,,Team Lead,,6
14,Nizam Ali,9811111124,Delhi,2022-07-01,,Team Lead,,7
15,Kishan Pal,9811111125,Delhi,2022-08-15,,Team Lead,,7
16,MD HASEEB,8292921167,Delhi,2023-01-15,,Driver,8,4
17,ASHLAM JI,9871555310,Delhi,2023-01-20,,Driver,8,4
18,MD SALMAN 2,9773834676,Delhi,2023-02-01,,Driver,9,4
19,NAUSHAD ALI,8860165801,Delhi,2023-02-10,,Driver,9,4
20,GOURAV,9990975831,Delhi,2023-03-01,,Driver,10,5
21,ANKIT KUMAR,9286108843,Delhi,2023-03-15,,Driver,10,5
22,EJAJ,9312197141,Delhi,2023-04-01,,Driver,11,5
23,BRIJMOHAN,9650963981,Delhi,2023-04-15,,Driver,11,5
24,AAKASH BANGALI,9266041277,Delhi,2023-05-01,,Driver,12,6
25,VIKASH,8604048791,Faridabad,2023-05-15,,Driver,12,6
26,RAJAN,7678471755,Faridabad,2023-06-01,,Driver,13,6
27,SHAHID,9971774213,Faridabad,2023-06-15,,Driver,13,6
28,JEEVESH,9870909765,Faridabad,2023-07-01,,Driver,14,7
29,HARISH,9717615307,Faridabad,2023-07-15,,Driver,14,7
30,SAHIL,9958760503,Faridabad,2023-08-01,,Driver,15,7
31,ARUN,8826782096,Faridabad,2023-08-15,,Driver,15,7
32,SHANKAR,8826604399,Faridabad,2024-01-10,,Driver,8,4
33,BABLU RAM,9289915301,Faridabad,2024-01-20,,Driver,9,4
34,ARMAN,7827697814,Delhi,2024-02-01,,Driver,10,5
35,AZAZ,8700432885,Delhi,2024-02-15,,Driver,10,5
36,ANGAD,9000000000,Delhi,2024-03-01,,Driver,11,5
37,MOBEEN AHMAD,9839155427,Delhi,2024-03-15,,Driver,11,5
38,FARHAN,9999258827,Delhi,2024-04-01,,Driver,12,6
39,SANNI,8287123481,Delhi,2024-04-15,,Driver,12,6
40,JATIN,8587960541,Delhi,2024-05-01,,Driver,13,6
41,SAHIL NEW,9811122233,Delhi,2024-05-15,,Driver,13,6
42,PRASHANT,8979113735,Delhi,2024-06-01,,Driver,14,7
43,SUMIT,7895808142,Delhi,2024-06-15,,Driver,14,7
44,ISHANT,9811133344,Delhi,2024-07-01,,Driver,15,7
45,GHURAN YADAV,9811144455,Delhi,2024-07-15,,Driver,15,7
46,YOGENDRA,8273795189,Delhi,2024-08-01,,Driver,8,4
47,SAMSHAD ALAM,9811166677,Delhi,2024-08-15,,Driver,9,4
48,RAHUL KUMAR,9811177788,Delhi,2024-09-01,,Driver,10,5
49,MOHIT,9811188899,Delhi,2024-09-15,,Driver,10,5
50,ANKIT,9811199900,Delhi,2024-10-01,,Driver,11,5
51,RANVEER,9811100011,Delhi,2024-10-15,,Driver,11,5
52,SUSAIN,9811100022,Delhi,2024-11-01,,Driver,12,6
53,KAPIL,8595943699,Delhi,2024-11-15,,Driver,12,6
EOF

echo "✅ Employees.csv created (53 records)"

# ============================================================================
# 3. CLIENTS
# ============================================================================
cat > "$OUTPUT_DIR/Clients.csv" << 'EOF'
client_id,name,location_id
1,Amazon India Logistics,19
2,Flipkart Supply Chain,20
3,Delhivery Express,21
4,Blue Dart Aviation,22
5,BigBasket Stores,24
6,Zomato Delivery,25
7,Swiggy Logistics,19
8,Meesho Commerce,20
9,Myntra Fashion,21
10,Snapdeal Warehousing,22
11,JioMart Express,23
12,Dunzo Delivery,24
13,Urban Company Logistics,25
14,Blinkit Quick Commerce,19
15,Zepto Instant Delivery,20
EOF

echo "✅ Clients.csv created (15 records)"

# ============================================================================
# 4. VENDORS
# ============================================================================
cat > "$OUTPUT_DIR/Vendors.csv" << 'EOF'
vendor_id,name,location_id
1,ABC Vehicle Suppliers,4
2,XYZ Auto Services,2
3,Delhi Tyres & Parts,8
4,NCR Fuel Station,3
5,Premium Vehicle Leasing,1
6,Quick Fix Garage,5
7,Metro Logistics Support,6
8,Reliable Transport Vendors,7
EOF

echo "✅ Vendors.csv created (8 records)"

# ============================================================================
# 5. VEHICLES
# ============================================================================
cat > "$OUTPUT_DIR/Vehicles.csv" << 'EOF'
vehicle_id,reg_no,model_oem,ownership_mode,status,size,insurance_renewal_date,rc_renewal_date,current_location_id
1,DL-1C-A1234,Tata Ace,Company Owned,Running,Small,2026-03-15,2027-06-20,1
2,DL-2C-B2345,Mahindra Bolero Pickup,Company Owned,Running,Medium,2026-05-20,2027-08-15,2
3,DL-3C-C3456,Eicher Pro 1049,Company Owned,Running,Large,2026-07-10,2027-10-25,3
4,DL-4C-A4567,Tata 407,Vendor Owned,Running,Medium,2026-02-18,2027-04-12,4
5,DL-5C-B5678,Ashok Leyland Dost,Company Owned,Running,Small,2026-08-25,2027-12-30,5
6,DL-6C-C6789,Mahindra Supro,Company Owned,Service,Small,2026-04-10,2027-07-15,6
7,DL-7C-A7890,Tata Ace,Vendor Owned,Running,Small,2026-06-15,2027-09-20,7
8,DL-8C-B8901,Eicher Pro 1049,Company Owned,Running,Large,2026-09-30,2028-01-15,8
9,DL-1C-C9012,Tata 407,Company Owned,Running,Medium,2026-01-20,2027-03-25,9
10,DL-2C-A0123,Mahindra Bolero Pickup,Vendor Owned,Running,Medium,2026-11-05,2027-11-30,10
11,DL-3C-B1234,Ashok Leyland Dost,Company Owned,Accidental,Small,2026-03-28,2027-05-18,1
12,DL-4C-C2345,Tata Ace,Company Owned,Running,Small,2026-05-12,2027-08-22,2
13,DL-5C-A3456,Mahindra Supro,Vendor Owned,Running,Small,2026-07-22,2027-10-10,3
14,DL-6C-B4567,Eicher Pro 1049,Company Owned,Running,Large,2026-02-05,2027-04-15,4
15,DL-7C-C5678,Tata 407,Company Owned,Running,Medium,2026-08-18,2027-12-20,5
16,DL-8C-A6789,Mahindra Bolero Pickup,Vendor Owned,Running,Medium,2026-04-25,2027-06-28,6
17,DL-1C-B7890,Ashok Leyland Dost,Company Owned,Service,Small,2026-06-08,2027-09-12,7
18,DL-2C-C8901,Tata Ace,Company Owned,Running,Small,2026-09-14,2028-01-08,8
19,DL-3C-A9012,Eicher Pro 1049,Vendor Owned,Running,Large,2026-01-30,2027-03-18,9
20,DL-4C-B0123,Tata 407,Company Owned,Running,Medium,2026-11-22,2027-11-15,10
21,DL-5C-C1234,Mahindra Bolero Pickup,Company Owned,Running,Medium,2026-03-10,2027-05-25,1
22,DL-6C-A2345,Ashok Leyland Dost,Vendor Owned,Running,Small,2026-05-28,2027-08-08,2
23,DL-7C-B3456,Mahindra Supro,Company Owned,Running,Small,2026-07-15,2027-10-18,3
24,DL-8C-C4567,Tata Ace,Company Owned,Service,Small,2026-02-22,2027-04-30,4
25,DL-1C-A5678,Eicher Pro 1049,Vendor Owned,Running,Large,2026-08-05,2027-12-12,5
26,DL-2C-B6789,Tata 407,Company Owned,Running,Medium,2026-04-18,2027-07-22,6
27,DL-3C-C7890,Mahindra Bolero Pickup,Company Owned,Running,Medium,2026-06-25,2027-09-28,7
28,DL-4C-A8901,Ashok Leyland Dost,Vendor Owned,Running,Small,2026-09-08,2028-01-22,8
29,DL-5C-B9012,Mahindra Supro,Company Owned,Running,Small,2026-01-15,2027-03-10,9
30,DL-6C-C0123,Tata Ace,Company Owned,Running,Small,2026-11-28,2027-11-20,10
31,DL-7C-A1234,Eicher Pro 1049,Vendor Owned,Running,Large,2026-03-22,2027-05-12,1
32,DL-8C-B2345,Tata 407,Company Owned,Running,Medium,2026-05-18,2027-08-18,2
33,DL-1C-C3456,Mahindra Bolero Pickup,Company Owned,Running,Medium,2026-07-28,2027-10-22,3
34,DL-2C-A4567,Ashok Leyland Dost,Vendor Owned,Running,Small,2026-02-12,2027-04-08,4
35,DL-3C-B5678,Mahindra Supro,Company Owned,Running,Small,2026-08-22,2027-12-28,5
36,DL-4C-C6789,Tata Ace,Company Owned,Accidental,Small,2026-04-08,2027-06-15,6
37,DL-5C-A7890,Eicher Pro 1049,Vendor Owned,Running,Large,2026-06-18,2027-09-22,7
38,DL-6C-B8901,Tata 407,Company Owned,Running,Medium,2026-09-22,2028-01-18,8
39,DL-7C-C9012,Mahindra Bolero Pickup,Company Owned,Running,Medium,2026-01-28,2027-03-22,9
40,DL-8C-A0123,Ashok Leyland Dost,Vendor Owned,Running,Small,2026-11-12,2027-11-08,10
41,DL-1C-B1234,Mahindra Supro,Company Owned,Running,Small,2026-03-18,2027-05-28,1
42,DL-2C-C2345,Tata Ace,Company Owned,Running,Small,2026-05-25,2027-08-12,2
43,DL-3C-A3456,Eicher Pro 1049,Company Owned,Running,Large,2026-07-08,2027-10-28,3
44,DL-4C-B4567,Tata 407,Company Owned,Running,Medium,2026-02-28,2027-04-22,4
45,DL-5C-C5678,Mahindra Bolero Pickup,Company Owned,Running,Medium,2026-08-12,2027-12-08,5
EOF

echo "✅ Vehicles.csv created (45 records)"

echo ""
echo "=" | tr '=' '=' | head -c 60 && echo
echo "✅ Master Data CSV files created successfully!"
echo ""
echo "📁 Location: $OUTPUT_DIR"
echo ""
echo "📋 Files created:"
echo "   • Locations.csv (25 records)"
echo "   • Employees.csv (53 records)"
echo "   • Clients.csv (15 records)"
echo "   • Vendors.csv (8 records)"
echo "   • Vehicles.csv (45 records)"
echo ""
echo "⚠️  Note: Transactional data (Deployments, Attendance, Reimbursements)"
echo "   will require Python with pandas/openpyxl for generation."
echo ""
echo "📝 To create Mock_Data01.xlsx:"
echo "   1. Open Excel/Libre Office"
echo "   2. Import each CSV file as a separate sheet"
echo "   3. Save as Mock_Data01.xlsx"
echo ""
echo "=" | tr '=' '=' | head -c 60 && echo
