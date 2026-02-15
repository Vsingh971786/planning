CREATE TYPE location_type_enum AS ENUM ('Parking', 'OriginHub', 'DestinationHub');
CREATE TYPE vehicle_status_enum AS ENUM ('Idle', 'Running', 'BreakDown');
CREATE TYPE expense_type_enum AS ENUM ('Toll', 'Puncture', 'Other');
CREATE TYPE employee_status_enum AS ENUM ('New', 'VerificationPending', 'Active', 'ServingNotice', 'Inactive');
CREATE TYPE employee_type_enum AS ENUM ('Contract', 'FullTime', 'Consultant', 'PartTime');
CREATE TYPE deployment_type_enum AS ENUM ('Adhoc', 'Regular');
CREATE TYPE vehicle_ownership_mode_enum AS ENUM ('CompanyOwned', 'Leased', 'VendorOperated');

-- Designation Master
CREATE TABLE Designations (
    id SERIAL PRIMARY KEY,
    name VARCHAR(50) UNIQUE NOT NULL,
    description TEXT
);


-- Location Master
CREATE TABLE Locations (
    id SERIAL PRIMARY KEY,
    title VARCHAR(100) NOT NULL,
    address TEXT,
    pincode VARCHAR(10),
    location_type location_type_enum NOT NULL
);


-- Client Master
CREATE TABLE Clients (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    contact_person VARCHAR(100),
    contact_number VARCHAR(50),
    office_address VARCHAR(200),
    location_id INT,
    FOREIGN KEY (location_id) REFERENCES Locations(id)
);

-- Vendor Master
CREATE TABLE Vendors (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    contact_person VARCHAR(100),
    contact_number VARCHAR(50),
    office_address VARCHAR(200)
);


-- Employee Master
CREATE TABLE Employees (
    id SERIAL PRIMARY KEY,
    emp_code VARCHAR(20),
    name VARCHAR(100) NOT NULL,
    contact VARCHAR(20),
    address TEXT,
    joining_date DATE,
    last_date DATE,
    status employee_status_enum DEFAULT 'New',
    employee_type employee_type_enum DEFAULT 'FullTime',
    designation VARCHAR(50),
    team_leader_id INT,
    manager_id INT,
    verification_status TEXT,
    FOREIGN KEY (designation) REFERENCES Designations(name),
    FOREIGN KEY (team_leader_id) REFERENCES Employees(id),
    FOREIGN KEY (manager_id) REFERENCES Employees(id)
);

-- Vehicle Master
CREATE TABLE Vehicles (
    id SERIAL PRIMARY KEY,
    vin_id VARCHAR(50) UNIQUE NOT NULL,
    reg_no VARCHAR(20) UNIQUE NOT NULL,
    model_oem VARCHAR(50),
    ownership_mode vehicle_ownership_mode_enum DEFAULT 'Leased',
    status vehicle_status_enum DEFAULT 'Idle',
    length INT,
    finance_partner VARCHAR(100),
    insurance_renewal_date DATE,
    rc_renewal_date DATE,
    location_id INT,
    handler_emp_id INT,
    vendor_id INT,
    FOREIGN KEY (location_id) REFERENCES Locations(id),
    FOREIGN KEY (handler_emp_id) REFERENCES Employees(id),
    FOREIGN KEY (vendor_id) REFERENCES Vendors(id)
);

-- Main Deployment Table
CREATE TABLE Deployments (
    id SERIAL PRIMARY KEY,
    driver_id INT,
    vehicle_id INT,
    client_id INT,
    date DATE,
    kilometers_driven DECIMAL(10, 2),
    team_lead_id INT,
    deployment_type deployment_type_enum DEFAULT 'Regular',
    client_ref_id VARCHAR(50),
    comments TEXT,
    start_time TIMESTAMP,
    end_time TIMESTAMP,
    FOREIGN KEY (driver_id) REFERENCES Employees(id),
    FOREIGN KEY (vehicle_id) REFERENCES Vehicles(id),
    FOREIGN KEY (client_id) REFERENCES Clients(id),
    FOREIGN KEY (team_lead_id) REFERENCES Employees(id)
);

-- Attendance Table
CREATE TABLE Attendance (
    attendance_id SERIAL PRIMARY KEY,
    emp_id INT,
    start_datetime TIMESTAMP,
    end_datetime TIMESTAMP,
    location_id INT,
    FOREIGN KEY (emp_id) REFERENCES Employees(id),
    FOREIGN KEY (location_id) REFERENCES Locations(id)
);

-- Reimbursement Table
CREATE TABLE Reimbursements (
    reimbursement_id SERIAL PRIMARY KEY,
    vehicle_id INT,
    amount DECIMAL(10, 2),
    expense_date DATE,
    expense_type expense_type_enum,
    FOREIGN KEY (vehicle_id) REFERENCES Vehicles(id)
);