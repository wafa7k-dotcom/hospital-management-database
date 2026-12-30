-- Fictional sample data. No real people or patients.

INSERT INTO Department VALUES
    ('D001', 'Cardiology'), ('D002', 'Dermatology'), ('D003', 'Emergency'), ('D004', 'Pediatrics');

INSERT INTO Employee VALUES
    ('E001', 'Amal',   'Talal',   'F', '1980-04-12', 'amal@hospital.example',   98000, 'D001'),
    ('E002', 'Badr',   'Hassan',  'M', '1975-09-03', 'badr@hospital.example',   91000, 'D001'),
    ('E003', 'Dana',   'Omar',    'F', '1986-01-25', 'dana@hospital.example',   87000, 'D001'),
    ('E004', 'Fahad',  'Nasser',  'M', '1983-07-19', 'fahad@hospital.example',  84000, 'D002'),
    ('E005', 'Ghada',  'Saleh',   'F', '1990-11-08', 'ghada@hospital.example',  82000, 'D002'),
    ('E006', 'Hani',   'Yousef',  'M', '1978-02-14', 'hani@hospital.example',   95000, 'D003'),
    ('E007', 'Iman',   'Khalid',  'F', '1988-06-30', 'iman@hospital.example',   89000, 'D003'),
    ('E008', 'Jaber',  'Ali',     'M', '1992-03-21', 'jaber@hospital.example',  80000, 'D004'),
    ('E009', 'Kawthar','Majed',   'F', '1994-05-17', 'kawthar@hospital.example',48000, 'D001'),
    ('E010', 'Latifa', 'Sami',    'F', '1989-10-02', 'latifa@hospital.example', 46000, 'D003'),
    ('E011', 'Mazen',  'Adel',    'M', '1996-12-11', 'mazen@hospital.example',  44000, 'D003'),
    ('E012', 'Abeer',  'Waleed',  'F', '1991-08-27', 'abeer@hospital.example',  45000, 'D002'),
    ('E013', 'Nawaf',  'Talal',   'M', '1985-03-09', 'nawaf@hospital.example',  39000, 'D001'),
    ('E014', 'Rana',   'Zaid',    'F', '1998-07-07', 'rana@hospital.example',   36000, 'D004');

INSERT INTO Doctor VALUES
    ('DR01', 'E001', 'Cardiologist'),  ('DR02', 'E002', 'Cardiac surgeon'),
    ('DR03', 'E003', 'Cardiologist'),  ('DR04', 'E004', 'Dermatologist'),
    ('DR05', 'E005', 'Dermatologist'), ('DR06', 'E006', 'Emergency physician'),
    ('DR07', 'E007', 'Emergency physician'), ('DR08', 'E008', 'Pediatrician');

INSERT INTO Ward VALUES
    ('A1', 'Cardiac ward', 'D001'), ('A2', 'Skin ward', 'D002'),
    ('B1', 'Children ward', 'D004'), ('B2', 'Emergency ward', 'D003');

INSERT INTO Nurse VALUES
    ('N001', 'E009', 'A1'), ('N002', 'E010', 'B2'), ('N003', 'E011', 'B2'), ('N004', 'E012', 'A2');

INSERT INTO Staff VALUES
    ('S001', 'E013', 'Receptionist'), ('S002', 'E014', 'Accountant');

INSERT INTO Patient VALUES
    ('001098', 'Rand',  'Saad',    'F', '1995-02-18', 'O-'),
    ('001871', 'Salem', 'Harbi',   'M', '1967-10-05', 'A+'),
    ('002508', 'Maha',  'Sultan',  'F', '1988-04-22', 'O+'),
    ('002527', 'Turki', 'Faisal',  'M', '2001-01-13', 'B+'),
    ('002760', 'Noura', 'Ibrahim', 'F', '1979-12-01', 'AB-'),
    ('003015', 'Omar',  'Sayed',   'M', '2016-06-09', 'O-');

INSERT INTO Room VALUES
    ('R001', 'A101', 'A1'), ('R002', 'A102', 'A1'), ('R010', 'A201', 'A2'),
    ('R015', 'B101', 'B1'), ('R018', 'B201', 'B2');

INSERT INTO Appointment VALUES
    ('AP01', '001871', 'DR01', 'R001', '2023-10-01', '12:00'),
    ('AP02', '002508', 'DR04', 'R010', '2023-10-01', '12:00'),
    ('AP03', '002508', 'DR04', 'R010', '2023-10-15', '09:00'),
    ('AP04', '002508', 'DR05', 'R010', '2023-11-02', '10:30'),
    ('AP05', '002527', 'DR06', 'R018', '2023-10-03', '08:15'),
    ('AP06', '003015', 'DR08', 'R015', '2023-10-04', '11:00'),
    ('AP07', '001098', 'DR07', 'R018', '2023-10-05', '14:00'),
    ('AP08', '002760', 'DR01', 'R001', '2023-10-06', '13:30'),
    ('AP09', '001871', 'DR01', 'R002', '2023-11-10', '12:30');

INSERT INTO Pharmacy VALUES
    ('M001', 'Paracetamol',    5.50, 400, 100, '2024-08-01'),
    ('M002', 'Aspirin',        7.00,  35,  60, '2023-12-15'),
    ('M003', 'Amlodipine',    32.00, 120,  50, '2025-03-01'),
    ('M004', 'Hydrocortisone',18.75,  20,  40, '2023-06-30'),
    ('M005', 'Methotrexate',  64.00,  75,  30, '2024-11-20');

INSERT INTO Prescription VALUES
    ('P001', '001871', 'DR01', 'M003', '2023-10-01', 'Sample dose A'),
    ('P002', '001871', 'DR01', 'M002', '2023-10-01', 'Sample dose B'),
    ('P003', '002508', 'DR04', 'M005', '2023-10-15', 'Sample dose C'),
    ('P004', '002527', 'DR07', 'M001', '2023-10-03', 'Sample dose D'),
    ('P005', '001098', 'DR07', 'M004', '2023-10-05', 'Sample dose E');

INSERT INTO Medical_Record VALUES
    ('MR01', '001871', 'DR01', 'Blood pressure', 'Medication and follow-up', '2023-10-01', NULL),
    ('MR02', '002508', 'DR04', 'Psoriasis',      'Topical treatment',        '2023-10-01', '2023-10-02'),
    ('MR03', '002527', 'DR06', 'Fracture',       'Cast',                     '2023-10-03', '2023-10-03'),
    ('MR04', '001098', 'DR07', 'Eczema',         'Skin cream',               '2023-10-05', NULL),
    ('MR05', '002760', 'DR01', 'Blood pressure', 'Lifestyle plan',           '2023-10-06', '2023-10-06');

INSERT INTO Bills VALUES
    ('B001', '001871', 450.00, '2023-10-01'), ('B002', '001871', 120.50, '2023-11-10'),
    ('B003', '002508', 300.00, '2023-10-15'), ('B004', '002527', 890.00, '2023-10-03'),
    ('B005', '002760', 210.00, '2023-10-06'), ('B006', '001098', 95.00,  '2023-10-05');

INSERT INTO Visitors VALUES
    ('001', 'Visitor One',   '001871', 'R002', '2023-10-02', '09:00'),
    ('002', 'Visitor Two',   '002508', 'R010', '2023-10-02', '10:00'),
    ('003', 'Visitor Three', '002527', 'R018', '2023-10-03', '09:00'),
    ('004', 'Visitor Four',  '001098', 'R018', '2023-10-05', '15:30'),
    ('005', 'Visitor Five',  '001871', 'R002', '2023-10-04', '13:00');
