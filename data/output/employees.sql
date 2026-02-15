-- Insert statements for Employees table
-- Generated from employees.csv
-- Total employees: 76
-- Insertion order respects hierarchical dependencies


-- Level 0: 1 employees
-- These employees have all their dependencies already inserted

INSERT INTO Employees (emp_code, name, contact, address, joining_date, last_date, status, employee_type, designation, team_leader_id, manager_id, verification_status)
VALUES ('TiD-039', 'PRAMOD SHARMA', NULL, 'DELHI', '2026-01-11', NULL, 'Active', 'FullTime', 'Branch Head', NULL, NULL, NULL);


-- Level 1: 10 employees
-- These employees have all their dependencies already inserted

INSERT INTO Employees (emp_code, name, contact, address, joining_date, last_date, status, employee_type, designation, team_leader_id, manager_id, verification_status)
VALUES ('TiD-041', 'VIJAY KUMAR SINGH', '9717866086', 'DELHI', '2026-01-21', NULL, 'Active', 'FullTime', 'IT Manager', NULL, (SELECT id FROM Employees WHERE emp_code = 'TiD-039'), NULL);

INSERT INTO Employees (emp_code, name, contact, address, joining_date, last_date, status, employee_type, designation, team_leader_id, manager_id, verification_status)
VALUES ('TiD-043', 'VIMALESH PANDEY', NULL, 'DELHI', '2026-01-01', NULL, 'Active', 'FullTime', 'Maintenance Incharge', NULL, (SELECT id FROM Employees WHERE emp_code = 'TiD-039'), NULL);

INSERT INTO Employees (emp_code, name, contact, address, joining_date, last_date, status, employee_type, designation, team_leader_id, manager_id, verification_status)
VALUES ('TiD-044', 'SURAJ GUPTA', NULL, 'DELHI', '2026-01-01', NULL, 'Active', 'FullTime', 'Op Manager', NULL, (SELECT id FROM Employees WHERE emp_code = 'TiD-039'), NULL);

INSERT INTO Employees (emp_code, name, contact, address, joining_date, last_date, status, employee_type, designation, team_leader_id, manager_id, verification_status)
VALUES ('TiD-045', 'PRITHVI RAJ', NULL, 'DELHI', '2026-01-01', NULL, 'Active', 'FullTime', 'Team Lead', NULL, (SELECT id FROM Employees WHERE emp_code = 'TiD-044'), NULL);

INSERT INTO Employees (emp_code, name, contact, address, joining_date, last_date, status, employee_type, designation, team_leader_id, manager_id, verification_status)
VALUES ('TiD-046', 'DHARMEDRA', NULL, 'AALI', '2026-01-01', NULL, 'Active', 'FullTime', 'Team Lead', NULL, (SELECT id FROM Employees WHERE emp_code = 'TiD-044'), NULL);

INSERT INTO Employees (emp_code, name, contact, address, joining_date, last_date, status, employee_type, designation, team_leader_id, manager_id, verification_status)
VALUES ('TiD-047', 'RAHUL CHOUHAN', NULL, 'GREATER NOIDA', '2026-01-01', NULL, 'Active', 'FullTime', 'Team Lead', NULL, (SELECT id FROM Employees WHERE emp_code = 'TiD-044'), NULL);

INSERT INTO Employees (emp_code, name, contact, address, joining_date, last_date, status, employee_type, designation, team_leader_id, manager_id, verification_status)
VALUES ('TiD-048', 'RAHUL YADAV', NULL, 'AALI', '2026-01-01', NULL, 'Active', 'FullTime', 'Team Lead', NULL, (SELECT id FROM Employees WHERE emp_code = 'TiD-044'), NULL);

INSERT INTO Employees (emp_code, name, contact, address, joining_date, last_date, status, employee_type, designation, team_leader_id, manager_id, verification_status)
VALUES ('TiD-049', 'SOURAV-TL', NULL, 'RANGPURI', '2026-01-01', NULL, 'Active', 'FullTime', 'Team Lead', NULL, (SELECT id FROM Employees WHERE emp_code = 'TiD-044'), NULL);

INSERT INTO Employees (emp_code, name, contact, address, joining_date, last_date, status, employee_type, designation, team_leader_id, manager_id, verification_status)
VALUES ('TiD-050', 'SAMAY SINGH', NULL, 'GGN PARKING', '2026-01-01', NULL, 'Active', 'FullTime', 'Team Lead', NULL, (SELECT id FROM Employees WHERE emp_code = 'TiD-044'), NULL);

INSERT INTO Employees (emp_code, name, contact, address, joining_date, last_date, status, employee_type, designation, team_leader_id, manager_id, verification_status)
VALUES ('TiD-051', 'SANTOSH', NULL, 'GREATER NOIDA', '2026-01-01', NULL, 'Active', 'FullTime', 'Team Lead', NULL, (SELECT id FROM Employees WHERE emp_code = 'TiD-044'), NULL);


-- Level 2: 51 employees
-- These employees have all their dependencies already inserted

INSERT INTO Employees (emp_code, name, contact, address, joining_date, last_date, status, employee_type, designation, team_leader_id, manager_id, verification_status)
VALUES ('TiD-035', 'SHUBAM', NULL, NULL, '2026-01-07', NULL, 'Active', 'FullTime', 'Driver', (SELECT id FROM Employees WHERE emp_code = 'TiD-049'), (SELECT id FROM Employees WHERE emp_code = 'TiD-044'), NULL);

INSERT INTO Employees (emp_code, name, contact, address, joining_date, last_date, status, employee_type, designation, team_leader_id, manager_id, verification_status)
VALUES ('EWD-242', 'AAKASH BANGALI', '9266041277', 'OKHLA', '2026-01-24', NULL, 'New', 'FullTime', 'Driver', (SELECT id FROM Employees WHERE emp_code = 'TiD-048'), (SELECT id FROM Employees WHERE emp_code = 'TiD-044'), NULL);

INSERT INTO Employees (emp_code, name, contact, address, joining_date, last_date, status, employee_type, designation, team_leader_id, manager_id, verification_status)
VALUES ('EwD-192', 'AJAY', NULL, 'FLIPKART', '2026-01-24', NULL, 'New', 'FullTime', 'Driver', (SELECT id FROM Employees WHERE emp_code = 'TiD-049'), (SELECT id FROM Employees WHERE emp_code = 'TiD-044'), NULL);

INSERT INTO Employees (emp_code, name, contact, address, joining_date, last_date, status, employee_type, designation, team_leader_id, manager_id, verification_status)
VALUES ('TiD-037', 'AKASH SINGH', NULL, NULL, '2026-01-09', NULL, 'Active', 'FullTime', 'Driver', (SELECT id FROM Employees WHERE emp_code = 'TiD-049'), (SELECT id FROM Employees WHERE emp_code = 'TiD-044'), NULL);

INSERT INTO Employees (emp_code, name, contact, address, joining_date, last_date, status, employee_type, designation, team_leader_id, manager_id, verification_status)
VALUES ('EwD-209', 'AMIR', NULL, 'AMAZON', '2026-01-24', NULL, 'New', 'FullTime', 'Driver', (SELECT id FROM Employees WHERE emp_code = 'TiD-049'), (SELECT id FROM Employees WHERE emp_code = 'TiD-044'), NULL);

INSERT INTO Employees (emp_code, name, contact, address, joining_date, last_date, status, employee_type, designation, team_leader_id, manager_id, verification_status)
VALUES ('TiD-031', 'ANSHUL', NULL, 'AMAZON', '2026-01-24', NULL, 'New', 'FullTime', 'Driver', (SELECT id FROM Employees WHERE emp_code = 'TiD-049'), (SELECT id FROM Employees WHERE emp_code = 'TiD-044'), NULL);

INSERT INTO Employees (emp_code, name, contact, address, joining_date, last_date, status, employee_type, designation, team_leader_id, manager_id, verification_status)
VALUES ('EwD-185', 'ARUN', '8826782096', 'FARIDABAD', '2026-01-24', NULL, 'New', 'FullTime', 'Driver', (SELECT id FROM Employees WHERE emp_code = 'TiD-048'), (SELECT id FROM Employees WHERE emp_code = 'TiD-044'), NULL);

INSERT INTO Employees (emp_code, name, contact, address, joining_date, last_date, status, employee_type, designation, team_leader_id, manager_id, verification_status)
VALUES ('EwD-204', 'ARUN', '7217742567', 'AMAZON', '2026-01-24', NULL, 'New', 'FullTime', 'Driver', (SELECT id FROM Employees WHERE emp_code = 'TiD-049'), (SELECT id FROM Employees WHERE emp_code = 'TiD-044'), NULL);

INSERT INTO Employees (emp_code, name, contact, address, joining_date, last_date, status, employee_type, designation, team_leader_id, manager_id, verification_status)
VALUES ('EwD-164', 'ASHISH', '9523847442', 'AMAZON', '2026-01-24', NULL, 'New', 'FullTime', 'Driver', (SELECT id FROM Employees WHERE emp_code = 'TiD-049'), (SELECT id FROM Employees WHERE emp_code = 'TiD-044'), NULL);

INSERT INTO Employees (emp_code, name, contact, address, joining_date, last_date, status, employee_type, designation, team_leader_id, manager_id, verification_status)
VALUES ('EwD-58', 'ASHLAM JI', '9871555310', 'LADOSARAI', '2026-01-24', NULL, 'New', 'FullTime', 'Driver', (SELECT id FROM Employees WHERE emp_code = 'TiD-048'), (SELECT id FROM Employees WHERE emp_code = 'TiD-044'), NULL);

INSERT INTO Employees (emp_code, name, contact, address, joining_date, last_date, status, employee_type, designation, team_leader_id, manager_id, verification_status)
VALUES ('TiD-026', 'ATUL  MISHRA', NULL, 'AMAZON', '2026-01-24', NULL, 'New', 'FullTime', 'Driver', (SELECT id FROM Employees WHERE emp_code = 'TiD-049'), (SELECT id FROM Employees WHERE emp_code = 'TiD-044'), NULL);

INSERT INTO Employees (emp_code, name, contact, address, joining_date, last_date, status, employee_type, designation, team_leader_id, manager_id, verification_status)
VALUES ('EWD-239', 'BRIJMOHAN', '9650963981', 'OKHLA', '2026-01-24', NULL, 'New', 'FullTime', 'Driver', (SELECT id FROM Employees WHERE emp_code = 'TiD-048'), (SELECT id FROM Employees WHERE emp_code = 'TiD-044'), NULL);

INSERT INTO Employees (emp_code, name, contact, address, joining_date, last_date, status, employee_type, designation, team_leader_id, manager_id, verification_status)
VALUES ('TiD-034', 'DIPAK ADOGE', NULL, 'AMAZON', '2026-01-06', NULL, 'Active', 'FullTime', 'Driver', (SELECT id FROM Employees WHERE emp_code = 'TiD-049'), (SELECT id FROM Employees WHERE emp_code = 'TiD-044'), NULL);

INSERT INTO Employees (emp_code, name, contact, address, joining_date, last_date, status, employee_type, designation, team_leader_id, manager_id, verification_status)
VALUES ('EwD-206', 'GAFFAR', '7818036122', 'AMAZON', '2026-01-24', NULL, 'New', 'FullTime', 'Driver', (SELECT id FROM Employees WHERE emp_code = 'TiD-049'), (SELECT id FROM Employees WHERE emp_code = 'TiD-044'), NULL);

INSERT INTO Employees (emp_code, name, contact, address, joining_date, last_date, status, employee_type, designation, team_leader_id, manager_id, verification_status)
VALUES ('TiD-033', 'GAFFAR 2', NULL, 'AMAZON', '2026-01-05', NULL, 'Active', 'FullTime', 'Driver', (SELECT id FROM Employees WHERE emp_code = 'TiD-049'), (SELECT id FROM Employees WHERE emp_code = 'TiD-044'), NULL);

INSERT INTO Employees (emp_code, name, contact, address, joining_date, last_date, status, employee_type, designation, team_leader_id, manager_id, verification_status)
VALUES ('TiD-006', 'GHURAN YADAV', '9870909765', 'OKHLA', '2026-01-02', NULL, 'Active', 'FullTime', 'Driver', (SELECT id FROM Employees WHERE emp_code = 'TiD-048'), (SELECT id FROM Employees WHERE emp_code = 'TiD-044'), NULL);

INSERT INTO Employees (emp_code, name, contact, address, joining_date, last_date, status, employee_type, designation, team_leader_id, manager_id, verification_status)
VALUES ('EwD-202', 'GOTAM', '8130584913', 'AMAZON', '2026-01-24', NULL, 'New', 'FullTime', 'Driver', (SELECT id FROM Employees WHERE emp_code = 'TiD-049'), (SELECT id FROM Employees WHERE emp_code = 'TiD-044'), NULL);

INSERT INTO Employees (emp_code, name, contact, address, joining_date, last_date, status, employee_type, designation, team_leader_id, manager_id, verification_status)
VALUES ('EwD-220', 'GOURAV', '9990975831', 'OKHLA', '2026-01-24', NULL, 'New', 'FullTime', 'Driver', (SELECT id FROM Employees WHERE emp_code = 'TiD-048'), (SELECT id FROM Employees WHERE emp_code = 'TiD-044'), NULL);

INSERT INTO Employees (emp_code, name, contact, address, joining_date, last_date, status, employee_type, designation, team_leader_id, manager_id, verification_status)
VALUES ('TiD-023', 'GURMEET (VENDOR)', '9069556661', 'OKHLA', '2026-01-24', NULL, 'New', 'Contract', 'Driver', (SELECT id FROM Employees WHERE emp_code = 'TiD-048'), (SELECT id FROM Employees WHERE emp_code = 'TiD-044'), NULL);

INSERT INTO Employees (emp_code, name, contact, address, joining_date, last_date, status, employee_type, designation, team_leader_id, manager_id, verification_status)
VALUES ('TiD-005', 'ISHANT', '9711516509', 'OKHLA', '2026-01-01', NULL, 'Active', 'FullTime', 'Driver', (SELECT id FROM Employees WHERE emp_code = 'TiD-048'), (SELECT id FROM Employees WHERE emp_code = 'TiD-044'), NULL);

INSERT INTO Employees (emp_code, name, contact, address, joining_date, last_date, status, employee_type, designation, team_leader_id, manager_id, verification_status)
VALUES ('EWD-236', 'JEEVESH', '9870909765', 'FARIDABAD', '2026-01-24', NULL, 'New', 'FullTime', 'Driver', (SELECT id FROM Employees WHERE emp_code = 'TiD-048'), (SELECT id FROM Employees WHERE emp_code = 'TiD-044'), NULL);

INSERT INTO Employees (emp_code, name, contact, address, joining_date, last_date, status, employee_type, designation, team_leader_id, manager_id, verification_status)
VALUES ('TiD-036', 'JIT BAHADUR', NULL, NULL, '2026-01-08', NULL, 'Active', 'FullTime', 'Driver', (SELECT id FROM Employees WHERE emp_code = 'TiD-049'), (SELECT id FROM Employees WHERE emp_code = 'TiD-044'), NULL);

INSERT INTO Employees (emp_code, name, contact, address, joining_date, last_date, status, employee_type, designation, team_leader_id, manager_id, verification_status)
VALUES ('TiD-027', 'KAMIL', NULL, 'AMAZON', '2026-01-24', NULL, 'New', 'FullTime', 'Driver', (SELECT id FROM Employees WHERE emp_code = 'TiD-049'), (SELECT id FROM Employees WHERE emp_code = 'TiD-044'), NULL);

INSERT INTO Employees (emp_code, name, contact, address, joining_date, last_date, status, employee_type, designation, team_leader_id, manager_id, verification_status)
VALUES ('TiD-025', 'KARAN SINGH', NULL, 'SFX MAYAPURI', '2026-01-24', NULL, 'New', 'FullTime', 'Driver', (SELECT id FROM Employees WHERE emp_code = 'TiD-049'), (SELECT id FROM Employees WHERE emp_code = 'TiD-044'), NULL);

INSERT INTO Employees (emp_code, name, contact, address, joining_date, last_date, status, employee_type, designation, team_leader_id, manager_id, verification_status)
VALUES ('TiD-002', 'KISHAN PAL', '8393963798', 'FARIDABAD', '2026-01-24', NULL, 'New', 'FullTime', 'Driver', (SELECT id FROM Employees WHERE emp_code = 'TiD-048'), (SELECT id FROM Employees WHERE emp_code = 'TiD-044'), NULL);

INSERT INTO Employees (emp_code, name, contact, address, joining_date, last_date, status, employee_type, designation, team_leader_id, manager_id, verification_status)
VALUES ('TiD-030', 'KUMARPAL', NULL, 'AMAZON', '2026-01-24', NULL, 'New', 'FullTime', 'Driver', (SELECT id FROM Employees WHERE emp_code = 'TiD-049'), (SELECT id FROM Employees WHERE emp_code = 'TiD-044'), NULL);

INSERT INTO Employees (emp_code, name, contact, address, joining_date, last_date, status, employee_type, designation, team_leader_id, manager_id, verification_status)
VALUES ('EwD-203', 'LAL BABU', '7311147758', 'AMAZON', '2026-01-24', NULL, 'New', 'FullTime', 'Driver', (SELECT id FROM Employees WHERE emp_code = 'TiD-049'), (SELECT id FROM Employees WHERE emp_code = 'TiD-044'), NULL);

INSERT INTO Employees (emp_code, name, contact, address, joining_date, last_date, status, employee_type, designation, team_leader_id, manager_id, verification_status)
VALUES ('EwD-212', 'LAVKUS', NULL, 'AMAZON', '2026-01-24', NULL, 'New', 'FullTime', 'Driver', (SELECT id FROM Employees WHERE emp_code = 'TiD-049'), (SELECT id FROM Employees WHERE emp_code = 'TiD-044'), NULL);

INSERT INTO Employees (emp_code, name, contact, address, joining_date, last_date, status, employee_type, designation, team_leader_id, manager_id, verification_status)
VALUES ('EwD-85', 'MD HASEEB', '8292921167', 'LADOSARAI', '2026-01-24', NULL, 'New', 'FullTime', 'Driver', (SELECT id FROM Employees WHERE emp_code = 'TiD-048'), (SELECT id FROM Employees WHERE emp_code = 'TiD-044'), NULL);

INSERT INTO Employees (emp_code, name, contact, address, joining_date, last_date, status, employee_type, designation, team_leader_id, manager_id, verification_status)
VALUES ('EWD-235', 'MD SALMAN 2', '9773834676', 'OKHLA', '2026-01-24', NULL, 'New', 'FullTime', 'Driver', (SELECT id FROM Employees WHERE emp_code = 'TiD-048'), (SELECT id FROM Employees WHERE emp_code = 'TiD-044'), NULL);

INSERT INTO Employees (emp_code, name, contact, address, joining_date, last_date, status, employee_type, designation, team_leader_id, manager_id, verification_status)
VALUES ('TiD-009', 'MOHIT', '9319697937', 'BADARPUR', '2026-01-24', NULL, 'Active', 'FullTime', 'Driver', (SELECT id FROM Employees WHERE emp_code = 'TiD-048'), (SELECT id FROM Employees WHERE emp_code = 'TiD-044'), 'done');

INSERT INTO Employees (emp_code, name, contact, address, joining_date, last_date, status, employee_type, designation, team_leader_id, manager_id, verification_status)
VALUES ('EwD-210', 'MUKESH', NULL, 'AMAZON', '2026-01-24', NULL, 'New', 'FullTime', 'Driver', (SELECT id FROM Employees WHERE emp_code = 'TiD-049'), (SELECT id FROM Employees WHERE emp_code = 'TiD-044'), NULL);

INSERT INTO Employees (emp_code, name, contact, address, joining_date, last_date, status, employee_type, designation, team_leader_id, manager_id, verification_status)
VALUES ('EwD-129', 'NAUSHAD ALI', '8860165801', 'OKHLA', '2026-01-24', NULL, 'New', 'FullTime', 'Driver', (SELECT id FROM Employees WHERE emp_code = 'TiD-048'), (SELECT id FROM Employees WHERE emp_code = 'TiD-044'), NULL);

INSERT INTO Employees (emp_code, name, contact, address, joining_date, last_date, status, employee_type, designation, team_leader_id, manager_id, verification_status)
VALUES ('TiD-011', 'NEERAJ KUMAR', '8130670992', NULL, '2026-01-24', NULL, 'New', 'FullTime', 'Driver', (SELECT id FROM Employees WHERE emp_code = 'TiD-048'), (SELECT id FROM Employees WHERE emp_code = 'TiD-044'), NULL);

INSERT INTO Employees (emp_code, name, contact, address, joining_date, last_date, status, employee_type, designation, team_leader_id, manager_id, verification_status)
VALUES ('TiD-010', 'NIZAM', '8800949809', 'SHAHPUR JAT', '2026-01-24', NULL, 'New', 'FullTime', 'Driver', (SELECT id FROM Employees WHERE emp_code = 'TiD-048'), (SELECT id FROM Employees WHERE emp_code = 'TiD-044'), NULL);

INSERT INTO Employees (emp_code, name, contact, address, joining_date, last_date, status, employee_type, designation, team_leader_id, manager_id, verification_status)
VALUES ('TiD-008', 'RAHUL KUMAR', '9873045699', 'FARIDABAD', '2026-01-04', NULL, 'Active', 'FullTime', 'Driver', (SELECT id FROM Employees WHERE emp_code = 'TiD-048'), (SELECT id FROM Employees WHERE emp_code = 'TiD-044'), NULL);

INSERT INTO Employees (emp_code, name, contact, address, joining_date, last_date, status, employee_type, designation, team_leader_id, manager_id, verification_status)
VALUES ('TiD-001', 'RAJAN', '7678471755', 'FARIDABAD', '2026-01-24', NULL, 'New', 'FullTime', 'Driver', (SELECT id FROM Employees WHERE emp_code = 'TiD-048'), (SELECT id FROM Employees WHERE emp_code = 'TiD-044'), NULL);

INSERT INTO Employees (emp_code, name, contact, address, joining_date, last_date, status, employee_type, designation, team_leader_id, manager_id, verification_status)
VALUES ('TiD-032', 'RAMU YADAV', NULL, 'AMAZON', '2026-01-24', NULL, 'New', 'FullTime', 'Driver', (SELECT id FROM Employees WHERE emp_code = 'TiD-049'), (SELECT id FROM Employees WHERE emp_code = 'TiD-044'), NULL);

INSERT INTO Employees (emp_code, name, contact, address, joining_date, last_date, status, employee_type, designation, team_leader_id, manager_id, verification_status)
VALUES ('TiD-024', 'RAMVEER', '7467097886', 'AMAZON', '2026-01-24', NULL, 'New', 'FullTime', 'Driver', (SELECT id FROM Employees WHERE emp_code = 'TiD-049'), (SELECT id FROM Employees WHERE emp_code = 'TiD-044'), NULL);

INSERT INTO Employees (emp_code, name, contact, address, joining_date, last_date, status, employee_type, designation, team_leader_id, manager_id, verification_status)
VALUES ('TiD-014', 'ROHIT', '9717655032', 'SULTANPURI', '2026-01-24', NULL, 'New', 'FullTime', 'Driver', (SELECT id FROM Employees WHERE emp_code = 'TiD-049'), (SELECT id FROM Employees WHERE emp_code = 'TiD-044'), NULL);

INSERT INTO Employees (emp_code, name, contact, address, joining_date, last_date, status, employee_type, designation, team_leader_id, manager_id, verification_status)
VALUES ('EwD-184', 'SAHIL', '9958760503', 'FARIDABAD', '2026-01-24', NULL, 'New', 'FullTime', 'Driver', (SELECT id FROM Employees WHERE emp_code = 'TiD-048'), (SELECT id FROM Employees WHERE emp_code = 'TiD-044'), NULL);

INSERT INTO Employees (emp_code, name, contact, address, joining_date, last_date, status, employee_type, designation, team_leader_id, manager_id, verification_status)
VALUES ('TiD-003', 'SAHIL NEW', '9899461771', 'OKHLA', '2026-01-01', NULL, 'Active', 'FullTime', 'Driver', (SELECT id FROM Employees WHERE emp_code = 'TiD-048'), (SELECT id FROM Employees WHERE emp_code = 'TiD-044'), NULL);

INSERT INTO Employees (emp_code, name, contact, address, joining_date, last_date, status, employee_type, designation, team_leader_id, manager_id, verification_status)
VALUES ('TiD-029', 'SAMIM', NULL, 'AMAZON', '2026-01-24', NULL, 'New', 'FullTime', 'Driver', (SELECT id FROM Employees WHERE emp_code = 'TiD-049'), (SELECT id FROM Employees WHERE emp_code = 'TiD-044'), NULL);

INSERT INTO Employees (emp_code, name, contact, address, joining_date, last_date, status, employee_type, designation, team_leader_id, manager_id, verification_status)
VALUES ('EwD-121', 'SHAHID', '9971774213', 'FARIDABAD', '2026-01-24', NULL, 'New', 'FullTime', 'Driver', (SELECT id FROM Employees WHERE emp_code = 'TiD-048'), (SELECT id FROM Employees WHERE emp_code = 'TiD-044'), NULL);

INSERT INTO Employees (emp_code, name, contact, address, joining_date, last_date, status, employee_type, designation, team_leader_id, manager_id, verification_status)
VALUES ('TiD-007', 'SOURAV MORAYA (VENDOR)', '9899895209', 'FARIDABAD', '2026-01-03', NULL, 'Active', 'Contract', 'Driver', (SELECT id FROM Employees WHERE emp_code = 'TiD-048'), (SELECT id FROM Employees WHERE emp_code = 'TiD-044'), NULL);

INSERT INTO Employees (emp_code, name, contact, address, joining_date, last_date, status, employee_type, designation, team_leader_id, manager_id, verification_status)
VALUES ('TiD-004', 'SUMIT', '7895808142', 'BADARPUR', '2026-01-01', NULL, 'Active', 'FullTime', 'Driver', (SELECT id FROM Employees WHERE emp_code = 'TiD-048'), (SELECT id FROM Employees WHERE emp_code = 'TiD-044'), NULL);

INSERT INTO Employees (emp_code, name, contact, address, joining_date, last_date, status, employee_type, designation, team_leader_id, manager_id, verification_status)
VALUES ('TiD-012', 'SURAJ', '8743090281', NULL, '2026-01-24', NULL, 'New', 'FullTime', 'Driver', (SELECT id FROM Employees WHERE emp_code = 'TiD-048'), (SELECT id FROM Employees WHERE emp_code = 'TiD-044'), NULL);

INSERT INTO Employees (emp_code, name, contact, address, joining_date, last_date, status, employee_type, designation, team_leader_id, manager_id, verification_status)
VALUES ('TiD-028', 'SURAJ', NULL, 'AMAZON', '2026-01-24', NULL, 'New', 'FullTime', 'Driver', (SELECT id FROM Employees WHERE emp_code = 'TiD-049'), (SELECT id FROM Employees WHERE emp_code = 'TiD-044'), NULL);

INSERT INTO Employees (emp_code, name, contact, address, joining_date, last_date, status, employee_type, designation, team_leader_id, manager_id, verification_status)
VALUES ('TiD-038', 'ABHISHEK KUMAR', NULL, 'NORTH DELHI', '2026-01-10', NULL, 'Active', 'FullTime', 'Area Manager', NULL, (SELECT id FROM Employees WHERE emp_code = 'TiD-044'), NULL);

INSERT INTO Employees (emp_code, name, contact, address, joining_date, last_date, status, employee_type, designation, team_leader_id, manager_id, verification_status)
VALUES ('TiD-040', 'ABHISHEK KOUSHAL', NULL, 'DELHI', '2026-01-12', NULL, 'Active', 'FullTime', 'Data Manager', NULL, (SELECT id FROM Employees WHERE emp_code = 'TiD-044'), NULL);

INSERT INTO Employees (emp_code, name, contact, address, joining_date, last_date, status, employee_type, designation, team_leader_id, manager_id, verification_status)
VALUES ('TiD-042', 'MONISH MALIK', NULL, 'DELHI', '2026-01-01', NULL, 'Active', 'FullTime', 'Mail Man', NULL, (SELECT id FROM Employees WHERE emp_code = 'TiD-044'), NULL);


-- Level 3: 14 employees
-- These employees have all their dependencies already inserted

INSERT INTO Employees (emp_code, name, contact, address, joining_date, last_date, status, employee_type, designation, team_leader_id, manager_id, verification_status)
VALUES ('TiD-022', 'ABHISHEK', '9354052389', 'DWARKA RTS', '2026-01-24', NULL, 'New', 'FullTime', 'Driver', (SELECT id FROM Employees WHERE emp_code = 'TiD-038'), (SELECT id FROM Employees WHERE emp_code = 'TiD-044'), NULL);

INSERT INTO Employees (emp_code, name, contact, address, joining_date, last_date, status, employee_type, designation, team_leader_id, manager_id, verification_status)
VALUES ('EwD-136', 'ARMAN ( VENDOR)', '7827697814', 'KIRTI NAGAR', '2026-01-24', NULL, 'New', 'Contract', 'Driver', (SELECT id FROM Employees WHERE emp_code = 'TiD-038'), (SELECT id FROM Employees WHERE emp_code = 'TiD-044'), NULL);

INSERT INTO Employees (emp_code, name, contact, address, joining_date, last_date, status, employee_type, designation, team_leader_id, manager_id, verification_status)
VALUES ('EwD-150', 'AZAZ (VENDOR)', '8700432885', 'KIRTI NAGAR', '2026-01-24', NULL, 'VerificationPending', 'Contract', 'Driver', (SELECT id FROM Employees WHERE emp_code = 'TiD-038'), (SELECT id FROM Employees WHERE emp_code = 'TiD-044'), 'not done');

INSERT INTO Employees (emp_code, name, contact, address, joining_date, last_date, status, employee_type, designation, team_leader_id, manager_id, verification_status)
VALUES ('TiD-021', 'DHARMENDRA', NULL, 'DWARKA RTS', '2026-01-24', NULL, 'New', 'FullTime', 'Driver', (SELECT id FROM Employees WHERE emp_code = 'TiD-038'), (SELECT id FROM Employees WHERE emp_code = 'TiD-044'), NULL);

INSERT INTO Employees (emp_code, name, contact, address, joining_date, last_date, status, employee_type, designation, team_leader_id, manager_id, verification_status)
VALUES ('Ewd-196', 'FARHAN', '9999258827', 'BADLI', '2026-01-24', NULL, 'New', 'FullTime', 'Driver', (SELECT id FROM Employees WHERE emp_code = 'TiD-038'), (SELECT id FROM Employees WHERE emp_code = 'TiD-044'), NULL);

INSERT INTO Employees (emp_code, name, contact, address, joining_date, last_date, status, employee_type, designation, team_leader_id, manager_id, verification_status)
VALUES ('TiD-017', 'JATIN', '8587960541', 'KIRTI NAGAR', '2026-01-24', NULL, 'New', 'FullTime', 'Driver', (SELECT id FROM Employees WHERE emp_code = 'TiD-038'), (SELECT id FROM Employees WHERE emp_code = 'TiD-044'), NULL);

INSERT INTO Employees (emp_code, name, contact, address, joining_date, last_date, status, employee_type, designation, team_leader_id, manager_id, verification_status)
VALUES ('TiD-015', 'JOHIT', '9582748523', 'BADLI', '2026-01-24', NULL, 'New', 'FullTime', 'Driver', (SELECT id FROM Employees WHERE emp_code = 'TiD-038'), (SELECT id FROM Employees WHERE emp_code = 'TiD-044'), NULL);

INSERT INTO Employees (emp_code, name, contact, address, joining_date, last_date, status, employee_type, designation, team_leader_id, manager_id, verification_status)
VALUES ('TiD-013', 'KAPIL', '8595943699', 'BURARI', '2026-01-24', NULL, 'New', 'FullTime', 'Driver', (SELECT id FROM Employees WHERE emp_code = 'TiD-038'), (SELECT id FROM Employees WHERE emp_code = 'TiD-044'), NULL);

INSERT INTO Employees (emp_code, name, contact, address, joining_date, last_date, status, employee_type, designation, team_leader_id, manager_id, verification_status)
VALUES ('EwD-251', 'MOBEEN AHMAD', '9839155427', 'KIRTI NAGAR', '2026-01-24', NULL, 'New', 'FullTime', 'Driver', (SELECT id FROM Employees WHERE emp_code = 'TiD-038'), (SELECT id FROM Employees WHERE emp_code = 'TiD-044'), NULL);

INSERT INTO Employees (emp_code, name, contact, address, joining_date, last_date, status, employee_type, designation, team_leader_id, manager_id, verification_status)
VALUES ('TiD-016', 'PRASHANT', '8979113735', 'KIRTI NAGAR', '2026-01-24', NULL, 'New', 'FullTime', 'Driver', (SELECT id FROM Employees WHERE emp_code = 'TiD-038'), (SELECT id FROM Employees WHERE emp_code = 'TiD-044'), NULL);

INSERT INTO Employees (emp_code, name, contact, address, joining_date, last_date, status, employee_type, designation, team_leader_id, manager_id, verification_status)
VALUES ('EwD-179', 'ROHIT', '7217742567', 'AMAZON', '2026-01-24', NULL, 'New', 'FullTime', 'Driver', (SELECT id FROM Employees WHERE emp_code = 'TiD-038'), (SELECT id FROM Employees WHERE emp_code = 'TiD-044'), NULL);

INSERT INTO Employees (emp_code, name, contact, address, joining_date, last_date, status, employee_type, designation, team_leader_id, manager_id, verification_status)
VALUES ('TiD-019', 'SANNY', '8287123481', 'NAJAFGARH', '2026-01-24', NULL, 'New', 'FullTime', 'Driver', (SELECT id FROM Employees WHERE emp_code = 'TiD-038'), (SELECT id FROM Employees WHERE emp_code = 'TiD-044'), NULL);

INSERT INTO Employees (emp_code, name, contact, address, joining_date, last_date, status, employee_type, designation, team_leader_id, manager_id, verification_status)
VALUES ('TiD-018', 'VIVEK KR. MAURYA', '7388327742', 'KIRTI NAGAR', '2026-01-24', NULL, 'New', 'FullTime', 'Driver', (SELECT id FROM Employees WHERE emp_code = 'TiD-038'), (SELECT id FROM Employees WHERE emp_code = 'TiD-044'), NULL);

INSERT INTO Employees (emp_code, name, contact, address, joining_date, last_date, status, employee_type, designation, team_leader_id, manager_id, verification_status)
VALUES ('TiD-020', 'YOGENDRA', '8273795189', 'NAJAFGARH', '2026-01-24', NULL, 'New', 'FullTime', 'Driver', (SELECT id FROM Employees WHERE emp_code = 'TiD-038'), (SELECT id FROM Employees WHERE emp_code = 'TiD-044'), NULL);

