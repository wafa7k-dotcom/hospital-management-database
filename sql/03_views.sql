-- V1: six highest-paid employees
CREATE VIEW Top_Paid_Employees AS
SELECT FirstName, LastName, Salary FROM Employee ORDER BY Salary DESC LIMIT 6;

-- V2: number of nurses assigned to each ward
CREATE VIEW Ward_Nurse_Count AS
SELECT w.WardID, w.WardName, COUNT(n.NurseID) AS NurseCount
FROM Ward w LEFT JOIN Nurse n ON n.WardID = w.WardID
GROUP BY w.WardID, w.WardName;

-- V3: staff members and their roles
CREATE VIEW Staff_Roles AS
SELECT s.StaffID, e.FirstName, e.LastName, s.Role
FROM Staff s JOIN Employee e ON e.EmployeeID = s.EmployeeID;

-- V4: total billed to each patient
CREATE VIEW Patient_Bill_Total AS
SELECT p.PatientFile, p.FirstName, p.LastName, COALESCE(SUM(b.Amount), 0) AS TotalBilled
FROM Patient p LEFT JOIN Bills b ON b.PatientFile = p.PatientFile
GROUP BY p.PatientFile, p.FirstName, p.LastName;

-- V5: medicines with fewer than 50 units left
CREATE VIEW Low_Stock_Medicines AS
SELECT MedicineID, MedicineName, StockQuantity FROM Pharmacy WHERE StockQuantity < 50;

-- V6: rooms in ward A1
CREATE VIEW Ward_A1_Rooms AS
SELECT RoomID, RoomName FROM Room WHERE WardID = 'A1';
