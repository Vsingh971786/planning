-- Insert statements for Vehicles table
-- Generated from vehicles.csv
-- Total vehicles: 95
-- Note: Synthetic VINs generated for vehicles with missing VIN IDs (prefixed with SYNTH-)

-- Regular Vehicles: 82

INSERT INTO Vehicles (vin_id, reg_no, model_oem, ownership_mode, status, length, finance_partner, insurance_renewal_date, rc_renewal_date, location_id, handler_emp_id, vendor_id)
VALUES ('MD9EMHDL23K217146', 'DL51EV2341', 'EULER', 'Leased', 'Idle', 5, 'Gensol', '2025-10-30', '2026-11-15', 7, (SELECT id FROM Employees WHERE name LIKE '%ABHISHEK%' AND designation = 'Team Lead' LIMIT 1), NULL);
INSERT INTO Vehicles (vin_id, reg_no, model_oem, ownership_mode, status, length, finance_partner, insurance_renewal_date, rc_renewal_date, location_id, handler_emp_id, vendor_id)
VALUES ('MD9EMHDL24E217044', 'DL51EV9146', 'EULER', 'Leased', 'Idle', 5, 'Alt NRG', '2026-05-30', '2026-05-30', 7, (SELECT id FROM Employees WHERE name LIKE '%ABHISHEK%' AND designation = 'Team Lead' LIMIT 1), NULL);
INSERT INTO Vehicles (vin_id, reg_no, model_oem, ownership_mode, status, length, finance_partner, insurance_renewal_date, rc_renewal_date, location_id, handler_emp_id, vendor_id)
VALUES ('MD9EMHDL23G217145', 'DL51EV0579', 'EULER', 'Leased', 'Idle', 5, 'Amplus', '2027-08-27', '2026-08-24', 5, (SELECT id FROM Employees WHERE name LIKE '%ABHISHEK%' AND designation = 'Team Lead' LIMIT 1), NULL);
INSERT INTO Vehicles (vin_id, reg_no, model_oem, ownership_mode, status, length, finance_partner, insurance_renewal_date, rc_renewal_date, location_id, handler_emp_id, vendor_id)
VALUES ('MD9EMHDL23H217145', 'DL51EV1551', 'EULER', 'Leased', 'Idle', 5, 'Amplus', '2027-09-29', '2026-09-28', 6, (SELECT id FROM Employees WHERE name LIKE '%ABHISHEK%' AND designation = 'Team Lead' LIMIT 1), NULL);
INSERT INTO Vehicles (vin_id, reg_no, model_oem, ownership_mode, status, length, finance_partner, insurance_renewal_date, rc_renewal_date, location_id, handler_emp_id, vendor_id)
VALUES ('MD9EMHDL24C217203', 'DL51EV7660', 'EULER', 'Leased', 'Idle', 5, 'Amplus', '2026-03-29', '2026-03-26', 13, (SELECT id FROM Employees WHERE name LIKE '%ABHISHEK%' AND designation = 'Team Lead' LIMIT 1), NULL);
INSERT INTO Vehicles (vin_id, reg_no, model_oem, ownership_mode, status, length, finance_partner, insurance_renewal_date, rc_renewal_date, location_id, handler_emp_id, vendor_id)
VALUES ('MD9EMHDL23J217097', 'DL51EV1560', 'EULER', 'Leased', 'Idle', 5, 'Amplus', '2027-09-29', '2026-10-31', 6, (SELECT id FROM Employees WHERE name LIKE '%ABHISHEK%' AND designation = 'Team Lead' LIMIT 1), NULL);
INSERT INTO Vehicles (vin_id, reg_no, model_oem, ownership_mode, status, length, finance_partner, insurance_renewal_date, rc_renewal_date, location_id, handler_emp_id, vendor_id)
VALUES ('MD9EMHDL24C217196', 'DL51EV6679', 'EULER', 'Leased', 'Idle', 5, 'Alt NRG', '2026-03-26', '2026-03-26', 12, (SELECT id FROM Employees WHERE emp_code = 'TiD-045'), NULL);
INSERT INTO Vehicles (vin_id, reg_no, model_oem, ownership_mode, status, length, finance_partner, insurance_renewal_date, rc_renewal_date, location_id, handler_emp_id, vendor_id)
VALUES ('MD9EMHDL23H217118', 'DL51EV0692', 'EULER', 'Leased', 'Idle', 5, 'Amplus', '2027-08-27', '2026-08-24', 12, (SELECT id FROM Employees WHERE emp_code = 'TiD-045'), NULL);
INSERT INTO Vehicles (vin_id, reg_no, model_oem, ownership_mode, status, length, finance_partner, insurance_renewal_date, rc_renewal_date, location_id, handler_emp_id, vendor_id)
VALUES ('MD9EMHDL23H217147', 'DL51EV1556', 'EULER', 'Leased', 'Idle', 5, 'Amplus', '2027-09-29', '2026-09-28', 12, (SELECT id FROM Employees WHERE emp_code = 'TiD-045'), NULL);
INSERT INTO Vehicles (vin_id, reg_no, model_oem, ownership_mode, status, length, finance_partner, insurance_renewal_date, rc_renewal_date, location_id, handler_emp_id, vendor_id)
VALUES ('MD9EMHDL24C217106', 'DL51EV6760', 'EULER', 'Leased', 'Idle', 5, 'Alt NRG', '2026-03-26', '2026-03-26', 12, (SELECT id FROM Employees WHERE emp_code = 'TiD-045'), NULL);
INSERT INTO Vehicles (vin_id, reg_no, model_oem, ownership_mode, status, length, finance_partner, insurance_renewal_date, rc_renewal_date, location_id, handler_emp_id, vendor_id)
VALUES ('MD9EMHDL24D217258', 'DL51EV8701', 'EULER', 'Leased', 'Idle', 5, 'Amplus', '2026-04-29', '2026-04-29', 12, (SELECT id FROM Employees WHERE emp_code = 'TiD-045'), NULL);
INSERT INTO Vehicles (vin_id, reg_no, model_oem, ownership_mode, status, length, finance_partner, insurance_renewal_date, rc_renewal_date, location_id, handler_emp_id, vendor_id)
VALUES ('MD9EMHDL24C217192', 'DL51EV6607', 'EULER', 'Leased', 'Idle', 5, 'Alt NRG', '2026-03-26', '2026-03-26', 12, (SELECT id FROM Employees WHERE emp_code = 'TiD-045'), NULL);
INSERT INTO Vehicles (vin_id, reg_no, model_oem, ownership_mode, status, length, finance_partner, insurance_renewal_date, rc_renewal_date, location_id, handler_emp_id, vendor_id)
VALUES ('MD9EMHDL24D217068', 'DL51EV8753', 'EULER', 'Leased', 'Idle', 5, 'Amplus', '2026-04-29', '2026-04-29', 12, (SELECT id FROM Employees WHERE emp_code = 'TiD-045'), NULL);
INSERT INTO Vehicles (vin_id, reg_no, model_oem, ownership_mode, status, length, finance_partner, insurance_renewal_date, rc_renewal_date, location_id, handler_emp_id, vendor_id)
VALUES ('MD9EMHDL24C217215', 'DL51EV7398', 'EULER', 'Leased', 'Idle', 5, 'Amplus', '2026-03-29', '2025-03-27', 12, (SELECT id FROM Employees WHERE emp_code = 'TiD-045'), NULL);
INSERT INTO Vehicles (vin_id, reg_no, model_oem, ownership_mode, status, length, finance_partner, insurance_renewal_date, rc_renewal_date, location_id, handler_emp_id, vendor_id)
VALUES ('MD9EMHDL23H217242', 'DL51EV1550', 'EULER', 'Leased', 'BreakDown', 5, 'Amplus', '2027-09-29', '2026-09-28', 12, (SELECT id FROM Employees WHERE emp_code = 'TiD-045'), NULL);
INSERT INTO Vehicles (vin_id, reg_no, model_oem, ownership_mode, status, length, finance_partner, insurance_renewal_date, rc_renewal_date, location_id, handler_emp_id, vendor_id)
VALUES ('MD9EMHDL23J217154', 'DL51EV2093', 'EULER', 'Leased', 'Idle', 5, 'Alt NRG', '2027-10-26', '2026-10-24', 12, (SELECT id FROM Employees WHERE emp_code = 'TiD-045'), NULL);
INSERT INTO Vehicles (vin_id, reg_no, model_oem, ownership_mode, status, length, finance_partner, insurance_renewal_date, rc_renewal_date, location_id, handler_emp_id, vendor_id)
VALUES ('MD9EMHDL24C217093', 'DL51EV7310', 'EULER', 'Leased', 'Idle', 5, 'Amplus', '2026-03-29', '2026-03-25', 12, (SELECT id FROM Employees WHERE emp_code = 'TiD-045'), NULL);
INSERT INTO Vehicles (vin_id, reg_no, model_oem, ownership_mode, status, length, finance_partner, insurance_renewal_date, rc_renewal_date, location_id, handler_emp_id, vendor_id)
VALUES ('MD9EMHDL23J217138', 'DL51EV1978', 'EULER', 'Leased', 'Idle', 5, 'Amplus', '2027-10-19', '2026-10-12', 12, (SELECT id FROM Employees WHERE emp_code = 'TiD-045'), NULL);
INSERT INTO Vehicles (vin_id, reg_no, model_oem, ownership_mode, status, length, finance_partner, insurance_renewal_date, rc_renewal_date, location_id, handler_emp_id, vendor_id)
VALUES ('MD9EMHDL24C217104', 'DL51EV7387', 'EULER', 'Leased', 'Idle', 5, 'Amplus', '2026-03-29', '2026-03-26', 12, (SELECT id FROM Employees WHERE emp_code = 'TiD-045'), NULL);
INSERT INTO Vehicles (vin_id, reg_no, model_oem, ownership_mode, status, length, finance_partner, insurance_renewal_date, rc_renewal_date, location_id, handler_emp_id, vendor_id)
VALUES ('MD9EMHDL24A217192', 'DL51EV4774', 'EULER', 'Leased', 'Idle', 5, 'Amplus', '2026-01-30', '2026-01-31', 14, (SELECT id FROM Employees WHERE emp_code = 'TiD-045'), NULL);
INSERT INTO Vehicles (vin_id, reg_no, model_oem, ownership_mode, status, length, finance_partner, insurance_renewal_date, rc_renewal_date, location_id, handler_emp_id, vendor_id)
VALUES ('SYNTH-DL51EV7649', 'DL51EV7649', 'EULER', 'Leased', 'Idle', 5, 'Amplus', NULL, NULL, 14, (SELECT id FROM Employees WHERE emp_code = 'TiD-045'), NULL);
INSERT INTO Vehicles (vin_id, reg_no, model_oem, ownership_mode, status, length, finance_partner, insurance_renewal_date, rc_renewal_date, location_id, handler_emp_id, vendor_id)
VALUES ('SYNTH-DL1LAK9266', 'DL1LAK9266', 'EULER', 'Leased', 'Idle', 5, 'Gensol', NULL, NULL, 12, (SELECT id FROM Employees WHERE emp_code = 'TiD-048'), NULL);
INSERT INTO Vehicles (vin_id, reg_no, model_oem, ownership_mode, status, length, finance_partner, insurance_renewal_date, rc_renewal_date, location_id, handler_emp_id, vendor_id)
VALUES ('MD9EMHDL24D217232', 'DL51EV8800', 'EULER', 'Leased', 'Idle', 5, 'Amplus', '2026-04-29', '2026-04-29', 12, (SELECT id FROM Employees WHERE emp_code = 'TiD-048'), NULL);
INSERT INTO Vehicles (vin_id, reg_no, model_oem, ownership_mode, status, length, finance_partner, insurance_renewal_date, rc_renewal_date, location_id, handler_emp_id, vendor_id)
VALUES ('MD9EMHDL24E217045', 'DL51EV9104', 'EULER', 'Leased', 'Idle', 5, 'Alt NRG', '2026-05-30', '2026-05-30', 12, (SELECT id FROM Employees WHERE emp_code = 'TiD-048'), NULL);
INSERT INTO Vehicles (vin_id, reg_no, model_oem, ownership_mode, status, length, finance_partner, insurance_renewal_date, rc_renewal_date, location_id, handler_emp_id, vendor_id)
VALUES ('MD9EMHDL23H217027', 'DL51EV0596', 'EULER', 'Leased', 'Idle', 5, 'Amplus', '2027-08-27', '2026-08-24', 12, (SELECT id FROM Employees WHERE emp_code = 'TiD-048'), NULL);
INSERT INTO Vehicles (vin_id, reg_no, model_oem, ownership_mode, status, length, finance_partner, insurance_renewal_date, rc_renewal_date, location_id, handler_emp_id, vendor_id)
VALUES ('MD9EMHDL23H217163', 'DL51EV1619', 'EULER', 'Leased', 'Idle', 5, 'Amplus', '2027-09-29', '2026-09-28', 12, (SELECT id FROM Employees WHERE emp_code = 'TiD-048'), NULL);
INSERT INTO Vehicles (vin_id, reg_no, model_oem, ownership_mode, status, length, finance_partner, insurance_renewal_date, rc_renewal_date, location_id, handler_emp_id, vendor_id)
VALUES ('MD9EMHDL24C217229', 'DL51EV7603', 'EULER', 'Leased', 'Idle', 5, 'Amplus', '2026-03-29', '2025-03-27', 12, (SELECT id FROM Employees WHERE emp_code = 'TiD-048'), NULL);
INSERT INTO Vehicles (vin_id, reg_no, model_oem, ownership_mode, status, length, finance_partner, insurance_renewal_date, rc_renewal_date, location_id, handler_emp_id, vendor_id)
VALUES ('MD9EMHDL23L217156', 'DL51EV3649', 'EULER', 'Leased', 'Idle', 5, 'Amplus', '2025-12-26', '2025-12-18', 12, (SELECT id FROM Employees WHERE emp_code = 'TiD-048'), NULL);
INSERT INTO Vehicles (vin_id, reg_no, model_oem, ownership_mode, status, length, finance_partner, insurance_renewal_date, rc_renewal_date, location_id, handler_emp_id, vendor_id)
VALUES ('SYNTH-DL1LAK9258', 'DL1LAK9258', 'EULER', 'Leased', 'Idle', 5, 'Gensol', '2026-11-29', NULL, 12, (SELECT id FROM Employees WHERE emp_code = 'TiD-048'), NULL);
INSERT INTO Vehicles (vin_id, reg_no, model_oem, ownership_mode, status, length, finance_partner, insurance_renewal_date, rc_renewal_date, location_id, handler_emp_id, vendor_id)
VALUES ('MD9EMHDL23H217195', 'DL51EV1506', 'EULER', 'Leased', 'Idle', 5, 'Amplus', '2027-09-29', '2026-09-28', 12, (SELECT id FROM Employees WHERE emp_code = 'TiD-048'), NULL);
INSERT INTO Vehicles (vin_id, reg_no, model_oem, ownership_mode, status, length, finance_partner, insurance_renewal_date, rc_renewal_date, location_id, handler_emp_id, vendor_id)
VALUES ('MD9EMHDL24C217180', 'DL51EV7380', 'EULER', 'Leased', 'Idle', 5, 'Amplus', '2026-03-29', '2026-03-27', 12, (SELECT id FROM Employees WHERE emp_code = 'TiD-048'), NULL);
INSERT INTO Vehicles (vin_id, reg_no, model_oem, ownership_mode, status, length, finance_partner, insurance_renewal_date, rc_renewal_date, location_id, handler_emp_id, vendor_id)
VALUES ('MD9EMHDL24E217068', 'DL51EV9145', 'EULER', 'Leased', 'BreakDown', 5, 'Alt NRG', '2026-05-30', '2026-05-30', 12, (SELECT id FROM Employees WHERE emp_code = 'TiD-048'), NULL);
INSERT INTO Vehicles (vin_id, reg_no, model_oem, ownership_mode, status, length, finance_partner, insurance_renewal_date, rc_renewal_date, location_id, handler_emp_id, vendor_id)
VALUES ('MD9EMHDL24D217204', 'DL51EV8735', 'EULER', 'Leased', 'Idle', 5, 'Amplus', '2026-04-28', '2026-04-25', 12, (SELECT id FROM Employees WHERE emp_code = 'TiD-048'), NULL);
INSERT INTO Vehicles (vin_id, reg_no, model_oem, ownership_mode, status, length, finance_partner, insurance_renewal_date, rc_renewal_date, location_id, handler_emp_id, vendor_id)
VALUES ('MD9EMHDL24C217173', 'DL51EV6777', 'EULER', 'Leased', 'Idle', 5, 'Alt NRG', '2026-03-26', '2026-03-26', 12, (SELECT id FROM Employees WHERE emp_code = 'TiD-048'), NULL);
INSERT INTO Vehicles (vin_id, reg_no, model_oem, ownership_mode, status, length, finance_partner, insurance_renewal_date, rc_renewal_date, location_id, handler_emp_id, vendor_id)
VALUES ('MD9EMHDL23J217168', 'DL51EV2086', 'EULER', 'Leased', 'Idle', 5, 'Amplus', NULL, NULL, 12, (SELECT id FROM Employees WHERE emp_code = 'TiD-048'), NULL);
INSERT INTO Vehicles (vin_id, reg_no, model_oem, ownership_mode, status, length, finance_partner, insurance_renewal_date, rc_renewal_date, location_id, handler_emp_id, vendor_id)
VALUES ('MD9EMHDL24A217113', 'DL51EV4760', 'EULER', 'Leased', 'Idle', 5, 'Amplus', '2026-01-30', '2026-01-31', 12, (SELECT id FROM Employees WHERE emp_code = 'TiD-048'), NULL);
INSERT INTO Vehicles (vin_id, reg_no, model_oem, ownership_mode, status, length, finance_partner, insurance_renewal_date, rc_renewal_date, location_id, handler_emp_id, vendor_id)
VALUES ('MD9EMHDL24D217227', 'DL51EV8782', 'EULER', 'Leased', 'Idle', 5, 'Amplus', '2026-04-28', '2026-04-25', 12, (SELECT id FROM Employees WHERE emp_code = 'TiD-048'), NULL);
INSERT INTO Vehicles (vin_id, reg_no, model_oem, ownership_mode, status, length, finance_partner, insurance_renewal_date, rc_renewal_date, location_id, handler_emp_id, vendor_id)
VALUES ('MD9EMHDL23G217118', 'DL51EV0649', 'EULER', 'Leased', 'Idle', 5, 'Amplus', '2027-08-27', '2026-08-24', 12, (SELECT id FROM Employees WHERE emp_code = 'TiD-048'), NULL);
INSERT INTO Vehicles (vin_id, reg_no, model_oem, ownership_mode, status, length, finance_partner, insurance_renewal_date, rc_renewal_date, location_id, handler_emp_id, vendor_id)
VALUES ('SYNTH-DL51EV0301', 'DL51EV0301', 'ALTIGREEN', 'Leased', 'Idle', 5, 'Amplus', '2027-08-16', '2026-08-13', 12, (SELECT id FROM Employees WHERE emp_code = 'TiD-048'), NULL);
INSERT INTO Vehicles (vin_id, reg_no, model_oem, ownership_mode, status, length, finance_partner, insurance_renewal_date, rc_renewal_date, location_id, handler_emp_id, vendor_id)
VALUES ('SYNTH-DL51EV0310', 'DL51EV0310', 'ALTIGREEN', 'Leased', 'Idle', 5, 'Amplus', '2027-08-16', '2026-08-13', 12, (SELECT id FROM Employees WHERE emp_code = 'TiD-048'), NULL);
INSERT INTO Vehicles (vin_id, reg_no, model_oem, ownership_mode, status, length, finance_partner, insurance_renewal_date, rc_renewal_date, location_id, handler_emp_id, vendor_id)
VALUES ('SYNTH-DL51EV0367', 'DL51EV0367', 'ALTIGREEN', 'Leased', 'Idle', 5, 'Amplus', NULL, NULL, 12, (SELECT id FROM Employees WHERE emp_code = 'TiD-048'), NULL);
INSERT INTO Vehicles (vin_id, reg_no, model_oem, ownership_mode, status, length, finance_partner, insurance_renewal_date, rc_renewal_date, location_id, handler_emp_id, vendor_id)
VALUES ('SYNTH-DL51EV0654', 'DL51EV0654', 'ALTIGREEN', 'Leased', 'Idle', 5, 'Amplus', NULL, NULL, 12, (SELECT id FROM Employees WHERE emp_code = 'TiD-048'), NULL);
INSERT INTO Vehicles (vin_id, reg_no, model_oem, ownership_mode, status, length, finance_partner, insurance_renewal_date, rc_renewal_date, location_id, handler_emp_id, vendor_id)
VALUES ('SYNTH-DL51EV0679', 'DL51EV0679', 'ALTIGREEN', 'Leased', 'Idle', 5, 'Amplus', '2027-08-27', '2026-08-23', 12, (SELECT id FROM Employees WHERE emp_code = 'TiD-048'), NULL);
INSERT INTO Vehicles (vin_id, reg_no, model_oem, ownership_mode, status, length, finance_partner, insurance_renewal_date, rc_renewal_date, location_id, handler_emp_id, vendor_id)
VALUES ('SYNTH-DL51EV0681', 'DL51EV0681', 'ALTIGREEN', 'Leased', 'Idle', 5, 'Amplus', '2027-08-27', '2026-08-24', 12, (SELECT id FROM Employees WHERE emp_code = 'TiD-048'), NULL);
INSERT INTO Vehicles (vin_id, reg_no, model_oem, ownership_mode, status, length, finance_partner, insurance_renewal_date, rc_renewal_date, location_id, handler_emp_id, vendor_id)
VALUES ('SYNTH-DL51EV6987', 'DL51EV6987', 'ALTIGREEN', 'Leased', 'Idle', 5, 'Amplus', '2026-03-27', '2026-03-26', 12, (SELECT id FROM Employees WHERE emp_code = 'TiD-048'), NULL);
INSERT INTO Vehicles (vin_id, reg_no, model_oem, ownership_mode, status, length, finance_partner, insurance_renewal_date, rc_renewal_date, location_id, handler_emp_id, vendor_id)
VALUES ('SYNTH-DL51EV1243', 'DL51EV1243', 'ALTIGREEN', 'Leased', 'Idle', 5, 'Amplus', NULL, NULL, 12, (SELECT id FROM Employees WHERE emp_code = 'TiD-048'), NULL);
INSERT INTO Vehicles (vin_id, reg_no, model_oem, ownership_mode, status, length, finance_partner, insurance_renewal_date, rc_renewal_date, location_id, handler_emp_id, vendor_id)
VALUES ('SYNTH-DL1LAP3578', 'DL1LAP3578', 'KINETIC', 'Leased', 'Idle', 5, 'Alt NRG', NULL, NULL, 12, (SELECT id FROM Employees WHERE emp_code = 'TiD-048'), NULL);
INSERT INTO Vehicles (vin_id, reg_no, model_oem, ownership_mode, status, length, finance_partner, insurance_renewal_date, rc_renewal_date, location_id, handler_emp_id, vendor_id)
VALUES ('SYNTH-DL1LAK6294', 'DL1LAK6294', 'EULER', 'Leased', 'Idle', 5, 'Alt NRG', '2026-07-30', '2026-07-30', 18, (SELECT id FROM Employees WHERE emp_code = 'TiD-050'), NULL);
INSERT INTO Vehicles (vin_id, reg_no, model_oem, ownership_mode, status, length, finance_partner, insurance_renewal_date, rc_renewal_date, location_id, handler_emp_id, vendor_id)
VALUES ('SYNTH-DL1LAK9243', 'DL1LAK9243', 'EULER', 'Leased', 'Idle', 5, 'Gensol', '2026-11-29', NULL, 18, (SELECT id FROM Employees WHERE emp_code = 'TiD-050'), NULL);
INSERT INTO Vehicles (vin_id, reg_no, model_oem, ownership_mode, status, length, finance_partner, insurance_renewal_date, rc_renewal_date, location_id, handler_emp_id, vendor_id)
VALUES ('MD9EMHDL24C217006', 'DL51EV6785', 'EULER', 'Leased', 'Idle', 5, 'Alt NRG', '2026-03-26', '2026-03-26', 18, (SELECT id FROM Employees WHERE emp_code = 'TiD-050'), NULL);
INSERT INTO Vehicles (vin_id, reg_no, model_oem, ownership_mode, status, length, finance_partner, insurance_renewal_date, rc_renewal_date, location_id, handler_emp_id, vendor_id)
VALUES ('MD9EMHDL24E217097', 'DL51EV9133', 'EULER', 'Leased', 'Idle', 5, 'Alt NRG', '2026-05-30', '2026-05-30', 18, (SELECT id FROM Employees WHERE emp_code = 'TiD-050'), NULL);
INSERT INTO Vehicles (vin_id, reg_no, model_oem, ownership_mode, status, length, finance_partner, insurance_renewal_date, rc_renewal_date, location_id, handler_emp_id, vendor_id)
VALUES ('MD9EMHDL23M217026', 'DL51EV3943', 'EULER', 'Leased', 'Idle', 5, 'Amplus', '2025-12-28', '2025-12-27', 18, (SELECT id FROM Employees WHERE emp_code = 'TiD-050'), NULL);
INSERT INTO Vehicles (vin_id, reg_no, model_oem, ownership_mode, status, length, finance_partner, insurance_renewal_date, rc_renewal_date, location_id, handler_emp_id, vendor_id)
VALUES ('MD9EMHDL23H217184', 'DL51EV1671', 'EULER', 'Leased', 'Idle', 5, 'Amplus + milestone', '2027-09-29', '2026-09-28', 18, (SELECT id FROM Employees WHERE emp_code = 'TiD-050'), NULL);
INSERT INTO Vehicles (vin_id, reg_no, model_oem, ownership_mode, status, length, finance_partner, insurance_renewal_date, rc_renewal_date, location_id, handler_emp_id, vendor_id)
VALUES ('MD9EMHDL24C217182', 'DL51EV7751', 'EULER', 'Leased', 'Idle', 5, 'Amplus', '2026-03-29', '2026-03-25', 18, (SELECT id FROM Employees WHERE emp_code = 'TiD-050'), NULL);
INSERT INTO Vehicles (vin_id, reg_no, model_oem, ownership_mode, status, length, finance_partner, insurance_renewal_date, rc_renewal_date, location_id, handler_emp_id, vendor_id)
VALUES ('MD9EMHDL24E217047', 'DL51EV9174', 'EULER', 'Leased', 'Idle', 5, 'Alt NRG', '2026-05-30', '2026-05-30', 18, (SELECT id FROM Employees WHERE emp_code = 'TiD-050'), NULL);
INSERT INTO Vehicles (vin_id, reg_no, model_oem, ownership_mode, status, length, finance_partner, insurance_renewal_date, rc_renewal_date, location_id, handler_emp_id, vendor_id)
VALUES ('MD9EMHDL24C217187', 'DL51EV7375', 'EULER', 'Leased', 'Idle', 5, 'Amplus', '2026-03-29', '2026-03-27', 18, (SELECT id FROM Employees WHERE emp_code = 'TiD-050'), NULL);
INSERT INTO Vehicles (vin_id, reg_no, model_oem, ownership_mode, status, length, finance_partner, insurance_renewal_date, rc_renewal_date, location_id, handler_emp_id, vendor_id)
VALUES ('MD9EMHDL23H217007', 'DL51EV0568', 'EULER', 'Leased', 'Idle', 5, 'Amplus', '2027-08-27', '2026-08-24', 18, (SELECT id FROM Employees WHERE emp_code = 'TiD-050'), NULL);
INSERT INTO Vehicles (vin_id, reg_no, model_oem, ownership_mode, status, length, finance_partner, insurance_renewal_date, rc_renewal_date, location_id, handler_emp_id, vendor_id)
VALUES ('MD9EMHDL23H217068', 'DL51EV0647', 'EULER', 'Leased', 'Idle', 5, 'Amplus', '2027-08-27', '2026-08-24', 18, (SELECT id FROM Employees WHERE emp_code = 'TiD-050'), NULL);
INSERT INTO Vehicles (vin_id, reg_no, model_oem, ownership_mode, status, length, finance_partner, insurance_renewal_date, rc_renewal_date, location_id, handler_emp_id, vendor_id)
VALUES ('MD9EMHDL24E217088', 'DL51EV9195', 'EULER', 'Leased', 'Idle', 5, 'Alt NRG', '2026-05-30', '2026-05-30', 18, (SELECT id FROM Employees WHERE emp_code = 'TiD-050'), NULL);
INSERT INTO Vehicles (vin_id, reg_no, model_oem, ownership_mode, status, length, finance_partner, insurance_renewal_date, rc_renewal_date, location_id, handler_emp_id, vendor_id)
VALUES ('MD9EMHDL23F217119', 'DL51GD9900', 'EULER', 'Leased', 'Idle', 5, 'Amplus', NULL, NULL, 14, (SELECT id FROM Employees WHERE emp_code = 'TiD-051'), NULL);
INSERT INTO Vehicles (vin_id, reg_no, model_oem, ownership_mode, status, length, finance_partner, insurance_renewal_date, rc_renewal_date, location_id, handler_emp_id, vendor_id)
VALUES ('MD9EMHDL23L217123', 'DL51EV3146', 'EULER', 'Leased', 'Idle', 5, 'Amplus', '2025-12-12', '2025-12-07', 14, (SELECT id FROM Employees WHERE emp_code = 'TiD-051'), NULL);
INSERT INTO Vehicles (vin_id, reg_no, model_oem, ownership_mode, status, length, finance_partner, insurance_renewal_date, rc_renewal_date, location_id, handler_emp_id, vendor_id)
VALUES ('SYNTH-DL1LAK9205', 'DL1LAK9205', 'EULER', 'Leased', 'Idle', 5, 'Gensol', '2026-11-29', '2025-12-01', 16, (SELECT id FROM Employees WHERE emp_code = 'TiD-049'), NULL);
INSERT INTO Vehicles (vin_id, reg_no, model_oem, ownership_mode, status, length, finance_partner, insurance_renewal_date, rc_renewal_date, location_id, handler_emp_id, vendor_id)
VALUES ('SYNTH-DL1LAK9274', 'DL1LAK9274', 'EULER', 'Leased', 'Idle', 5, 'Gensol', '2026-11-29', NULL, 16, (SELECT id FROM Employees WHERE emp_code = 'TiD-049'), NULL);
INSERT INTO Vehicles (vin_id, reg_no, model_oem, ownership_mode, status, length, finance_partner, insurance_renewal_date, rc_renewal_date, location_id, handler_emp_id, vendor_id)
VALUES ('SYNTH-DL1LAK9201', 'DL1LAK9201', 'EULER', 'Leased', 'Idle', 5, 'Gensol', '2026-11-29', NULL, 16, (SELECT id FROM Employees WHERE emp_code = 'TiD-049'), NULL);
INSERT INTO Vehicles (vin_id, reg_no, model_oem, ownership_mode, status, length, finance_partner, insurance_renewal_date, rc_renewal_date, location_id, handler_emp_id, vendor_id)
VALUES ('SYNTH-DL1LAK9292', 'DL1LAK9292', 'EULER', 'Leased', 'Idle', 5, 'Gensol', '2026-11-29', NULL, 16, (SELECT id FROM Employees WHERE emp_code = 'TiD-049'), NULL);
INSERT INTO Vehicles (vin_id, reg_no, model_oem, ownership_mode, status, length, finance_partner, insurance_renewal_date, rc_renewal_date, location_id, handler_emp_id, vendor_id)
VALUES ('SYNTH-DL1LAK9204', 'DL1LAK9204', 'EULER', 'Leased', 'Idle', 5, 'Gensol', '2026-11-29', NULL, 16, (SELECT id FROM Employees WHERE emp_code = 'TiD-049'), NULL);
INSERT INTO Vehicles (vin_id, reg_no, model_oem, ownership_mode, status, length, finance_partner, insurance_renewal_date, rc_renewal_date, location_id, handler_emp_id, vendor_id)
VALUES ('SYNTH-DL1LAK9267', 'DL1LAK9267', 'EULER', 'Leased', 'Idle', 5, 'Gensol', '2026-11-29', NULL, 16, (SELECT id FROM Employees WHERE emp_code = 'TiD-049'), NULL);
INSERT INTO Vehicles (vin_id, reg_no, model_oem, ownership_mode, status, length, finance_partner, insurance_renewal_date, rc_renewal_date, location_id, handler_emp_id, vendor_id)
VALUES ('MD9EMHDL23K217141', 'DL51EV2367', 'EULER', 'Leased', 'Idle', 5, 'Gensol', '2025-10-30', '2026-11-19', 16, (SELECT id FROM Employees WHERE emp_code = 'TiD-049'), NULL);
INSERT INTO Vehicles (vin_id, reg_no, model_oem, ownership_mode, status, length, finance_partner, insurance_renewal_date, rc_renewal_date, location_id, handler_emp_id, vendor_id)
VALUES ('MD9EMHDL23K217158', 'DL51EV2400', 'EULER', 'Leased', 'Idle', 5, 'Gensol', '2025-10-30', '2026-11-15', 16, (SELECT id FROM Employees WHERE emp_code = 'TiD-049'), NULL);
INSERT INTO Vehicles (vin_id, reg_no, model_oem, ownership_mode, status, length, finance_partner, insurance_renewal_date, rc_renewal_date, location_id, handler_emp_id, vendor_id)
VALUES ('MD9EMHDL23K217154', 'DL51EV2379', 'EULER', 'Leased', 'Idle', 5, 'Gensol', '2025-10-30', '2026-11-18', 16, (SELECT id FROM Employees WHERE emp_code = 'TiD-049'), NULL);
INSERT INTO Vehicles (vin_id, reg_no, model_oem, ownership_mode, status, length, finance_partner, insurance_renewal_date, rc_renewal_date, location_id, handler_emp_id, vendor_id)
VALUES ('MD9EMHDL23K217165', 'DL51EV2376', 'EULER', 'Leased', 'BreakDown', 5, 'Gensol', '2025-10-30', '2026-12-31', 16, (SELECT id FROM Employees WHERE emp_code = 'TiD-049'), NULL);
INSERT INTO Vehicles (vin_id, reg_no, model_oem, ownership_mode, status, length, finance_partner, insurance_renewal_date, rc_renewal_date, location_id, handler_emp_id, vendor_id)
VALUES ('MD9EMHDL24D217444', 'DL51EV9103', 'EULER', 'Leased', 'Idle', 5, 'Alt NRG', '2026-05-30', '2026-05-30', 16, (SELECT id FROM Employees WHERE emp_code = 'TiD-049'), NULL);
INSERT INTO Vehicles (vin_id, reg_no, model_oem, ownership_mode, status, length, finance_partner, insurance_renewal_date, rc_renewal_date, location_id, handler_emp_id, vendor_id)
VALUES ('MD9EMHDL24D217277', 'DL51EV8796', 'EULER', 'Leased', 'Idle', 5, 'Amplus', '2026-04-29', '2026-04-29', 16, (SELECT id FROM Employees WHERE emp_code = 'TiD-049'), NULL);
INSERT INTO Vehicles (vin_id, reg_no, model_oem, ownership_mode, status, length, finance_partner, insurance_renewal_date, rc_renewal_date, location_id, handler_emp_id, vendor_id)
VALUES ('MD9EMHDL23H217038', 'DL51EV0612', 'EULER', 'Leased', 'Idle', 5, 'Amplus', '2027-08-27', '2026-08-24', 16, (SELECT id FROM Employees WHERE emp_code = 'TiD-049'), NULL);
INSERT INTO Vehicles (vin_id, reg_no, model_oem, ownership_mode, status, length, finance_partner, insurance_renewal_date, rc_renewal_date, location_id, handler_emp_id, vendor_id)
VALUES ('SYNTH-DL51EV6994', 'DL51EV6994', 'ALTIGREEN', 'Leased', 'Idle', 5, 'Amplus', '2026-03-27', '2026-03-26', 16, (SELECT id FROM Employees WHERE emp_code = 'TiD-049'), NULL);
INSERT INTO Vehicles (vin_id, reg_no, model_oem, ownership_mode, status, length, finance_partner, insurance_renewal_date, rc_renewal_date, location_id, handler_emp_id, vendor_id)
VALUES ('SYNTH-DL51EV6939', 'DL51EV6939', 'ALTIGREEN', 'Leased', 'Idle', 5, 'Amplus', '2026-03-27', '2026-03-26', 16, (SELECT id FROM Employees WHERE emp_code = 'TiD-049'), NULL);
INSERT INTO Vehicles (vin_id, reg_no, model_oem, ownership_mode, status, length, finance_partner, insurance_renewal_date, rc_renewal_date, location_id, handler_emp_id, vendor_id)
VALUES ('MD9EMHDL24C217109', 'DL51EV7663', 'EULER', 'Leased', 'Idle', 5, 'Amplus', '2026-03-29', '2026-03-26', 16, (SELECT id FROM Employees WHERE emp_code = 'TiD-049'), NULL);
INSERT INTO Vehicles (vin_id, reg_no, model_oem, ownership_mode, status, length, finance_partner, insurance_renewal_date, rc_renewal_date, location_id, handler_emp_id, vendor_id)
VALUES ('MD9EMHDL24C217220', 'DL51EV7338', 'EULER', 'Leased', 'Idle', 5, 'Amplus', '2026-03-29', '2026-03-27', 16, (SELECT id FROM Employees WHERE emp_code = 'TiD-049'), NULL);
INSERT INTO Vehicles (vin_id, reg_no, model_oem, ownership_mode, status, length, finance_partner, insurance_renewal_date, rc_renewal_date, location_id, handler_emp_id, vendor_id)
VALUES ('MD9EMHDL23M217279', 'DL51EV4888', 'EULER', 'Leased', 'Idle', 5, 'Amplus', '2026-01-30', '2026-01-30', 16, (SELECT id FROM Employees WHERE emp_code = 'TiD-049'), NULL);
INSERT INTO Vehicles (vin_id, reg_no, model_oem, ownership_mode, status, length, finance_partner, insurance_renewal_date, rc_renewal_date, location_id, handler_emp_id, vendor_id)
VALUES ('SYNTH-DL51EV9189', 'DL51EV9189', 'EULER', 'Leased', 'Idle', 5, 'Alt NRG', '2026-05-30', '2026-05-30', 16, (SELECT id FROM Employees WHERE emp_code = 'TiD-049'), NULL);
INSERT INTO Vehicles (vin_id, reg_no, model_oem, ownership_mode, status, length, finance_partner, insurance_renewal_date, rc_renewal_date, location_id, handler_emp_id, vendor_id)
VALUES ('SYNTH-DL1LAK9276', 'DL1LAK9276', 'EULER', 'Leased', 'Idle', 5, 'Gensol', '2026-11-29', NULL, 16, (SELECT id FROM Employees WHERE emp_code = 'TiD-049'), NULL);
INSERT INTO Vehicles (vin_id, reg_no, model_oem, ownership_mode, status, length, finance_partner, insurance_renewal_date, rc_renewal_date, location_id, handler_emp_id, vendor_id)
VALUES ('MD9EMHDL23L217162', 'DL51EV3667', 'EULER', 'Leased', 'Idle', 5, 'Amplus', '2025-12-26', '2025-12-18', 16, (SELECT id FROM Employees WHERE emp_code = 'TiD-049'), NULL);

-- Vendor Operated Vehicles: 13

INSERT INTO Vehicles (vin_id, reg_no, model_oem, ownership_mode, status, length, finance_partner, insurance_renewal_date, rc_renewal_date, location_id, handler_emp_id, vendor_id)
VALUES ('MD9EMHDL24E217067', 'DL51EV9185', 'EULER', 'VendorOperated', 'Idle', 5, 'Alt NRG', '2026-05-30', '2026-05-30', 17, NULL, NULL);
INSERT INTO Vehicles (vin_id, reg_no, model_oem, ownership_mode, status, length, finance_partner, insurance_renewal_date, rc_renewal_date, location_id, handler_emp_id, vendor_id)
VALUES ('MD9EMHDL23J217089', 'DL51EV1911', 'EULER', 'VendorOperated', 'Idle', 5, 'Amplus', '2025-10-19', '2024-10-12', 17, NULL, NULL);
INSERT INTO Vehicles (vin_id, reg_no, model_oem, ownership_mode, status, length, finance_partner, insurance_renewal_date, rc_renewal_date, location_id, handler_emp_id, vendor_id)
VALUES ('MD9EMHDL23J217132', 'DL51EV1709', 'EULER', 'VendorOperated', 'Idle', 5, 'Amplus', '2025-10-09', '2025-10-08', 17, NULL, NULL);
INSERT INTO Vehicles (vin_id, reg_no, model_oem, ownership_mode, status, length, finance_partner, insurance_renewal_date, rc_renewal_date, location_id, handler_emp_id, vendor_id)
VALUES ('MD9EMHDL23F217048', 'DL51EV9856', 'EULER', 'VendorOperated', 'Idle', 5, 'Amplus', NULL, NULL, 17, NULL, NULL);
INSERT INTO Vehicles (vin_id, reg_no, model_oem, ownership_mode, status, length, finance_partner, insurance_renewal_date, rc_renewal_date, location_id, handler_emp_id, vendor_id)
VALUES ('MD9EMHDL23L217163', 'DL51EV3604', 'EULER', 'VendorOperated', 'Idle', 5, 'Amplus', '2027-12-22', '2025-12-03', 17, NULL, NULL);
INSERT INTO Vehicles (vin_id, reg_no, model_oem, ownership_mode, status, length, finance_partner, insurance_renewal_date, rc_renewal_date, location_id, handler_emp_id, vendor_id)
VALUES ('MD9EMHDL23F217126', 'DL51EV9813', 'EULER', 'VendorOperated', 'Idle', 5, 'Amplus', NULL, NULL, 17, NULL, NULL);
INSERT INTO Vehicles (vin_id, reg_no, model_oem, ownership_mode, status, length, finance_partner, insurance_renewal_date, rc_renewal_date, location_id, handler_emp_id, vendor_id)
VALUES ('MD9EMHDL23G217104', 'DL51EV0660', 'EULER', 'VendorOperated', 'Idle', 5, 'Amplus', '2025-08-27', '2026-08-24', 17, NULL, NULL);
INSERT INTO Vehicles (vin_id, reg_no, model_oem, ownership_mode, status, length, finance_partner, insurance_renewal_date, rc_renewal_date, location_id, handler_emp_id, vendor_id)
VALUES ('MD9EMHDL23H217003', 'DL51EV0532', 'EULER', 'VendorOperated', 'Idle', 5, 'Amplus', '2027-08-27', '2026-08-24', 17, NULL, NULL);
INSERT INTO Vehicles (vin_id, reg_no, model_oem, ownership_mode, status, length, finance_partner, insurance_renewal_date, rc_renewal_date, location_id, handler_emp_id, vendor_id)
VALUES ('MD9EMHDL24C217200', 'DL51EV7702', 'EULER', 'VendorOperated', 'Idle', 5, 'Amplus', '2026-03-29', '2026-03-25', 17, NULL, NULL);
INSERT INTO Vehicles (vin_id, reg_no, model_oem, ownership_mode, status, length, finance_partner, insurance_renewal_date, rc_renewal_date, location_id, handler_emp_id, vendor_id)
VALUES ('MD9EMHDL23J217143', 'DL51EV1772', 'EULER', 'VendorOperated', 'Idle', 5, 'Amplus', '2027-10-09', '2025-10-08', 17, NULL, NULL);
INSERT INTO Vehicles (vin_id, reg_no, model_oem, ownership_mode, status, length, finance_partner, insurance_renewal_date, rc_renewal_date, location_id, handler_emp_id, vendor_id)
VALUES ('MD9EMHDL23F217054', 'DL51GD9872', 'EULER', 'VendorOperated', 'Idle', 5, 'Amplus', NULL, NULL, 17, NULL, NULL);
INSERT INTO Vehicles (vin_id, reg_no, model_oem, ownership_mode, status, length, finance_partner, insurance_renewal_date, rc_renewal_date, location_id, handler_emp_id, vendor_id)
VALUES ('MD9EMHDL23H217107', 'DL51EV1639', 'EULER', 'VendorOperated', 'Idle', 5, 'Amplus', '2027-10-02', '2026-09-28', 17, NULL, NULL);
INSERT INTO Vehicles (vin_id, reg_no, model_oem, ownership_mode, status, length, finance_partner, insurance_renewal_date, rc_renewal_date, location_id, handler_emp_id, vendor_id)
VALUES ('MD9EMHDL23M217138', 'DL51EV3958', 'EULER', 'VendorOperated', 'Idle', 5, 'Amplus', '2025-12-28', '2025-12-27', 17, NULL, NULL);
