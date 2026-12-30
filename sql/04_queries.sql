-- Read-only queries. Numbers follow the project report; missing numbers are in 05_changes.sql.

-- Q1: patients without any prescription
SELECT p.* FROM Patient p
WHERE NOT EXISTS (SELECT 1 FROM Prescription r WHERE r.PatientFile = p.PatientFile);

-- Q3: patients with an appointment on 2023-10-01 at 12:00
SELECT p.PatientFile, p.FirstName, p.LastName
FROM Patient p JOIN Appointment a ON a.PatientFile = p.PatientFile
WHERE a.AppointmentDate = '2023-10-01' AND a.AppointmentTime = '12:00';

-- Q4: appointments in room A101
SELECT a.* FROM Appointment a JOIN Room r ON r.RoomID = a.RoomID WHERE r.RoomName = 'A101';

-- Q5: female employees in Cardiology
SELECT e.* FROM Employee e JOIN Department d ON d.DeptID = e.DeptID
WHERE e.Gender = 'F' AND d.DeptName = 'Cardiology';

-- Q6: medicines that expire between 2023-01-01 and 2024-01-01
SELECT * FROM Pharmacy WHERE ExpirationDate BETWEEN '2023-01-01' AND '2024-01-01';

-- Q7: prescriptions for medicines that cost more than 30
SELECT r.*, m.MedicineName, m.Price
FROM Prescription r JOIN Pharmacy m ON m.MedicineID = r.MedicineID WHERE m.Price > 30;

-- Q8: the patient named Rand
SELECT * FROM Patient WHERE FirstName = 'Rand';

-- Q9: patients who have not visited doctor DR08
SELECT p.* FROM Patient p
WHERE NOT EXISTS (
    SELECT 1 FROM Appointment a WHERE a.PatientFile = p.PatientFile AND a.DoctorID = 'DR08');

-- Q10: medicines with more stock than their reorder level
SELECT MedicineName, StockQuantity, ReorderLevel FROM Pharmacy WHERE StockQuantity > ReorderLevel;

-- Q11: five highest-paid doctors and their departments
SELECT e.FirstName, e.LastName, e.Salary, d.DeptName
FROM Doctor dr JOIN Employee e ON e.EmployeeID = dr.EmployeeID
JOIN Department d ON d.DeptID = e.DeptID ORDER BY e.Salary DESC LIMIT 5;

-- Q12: nurses with their gender
SELECT n.NurseID, e.FirstName, e.LastName, e.Gender
FROM Nurse n JOIN Employee e ON e.EmployeeID = n.EmployeeID;

-- Q13: doctors ordered by number of appointments
SELECT dr.DoctorID, COUNT(a.AppointmentID) AS Appointments
FROM Doctor dr LEFT JOIN Appointment a ON a.DoctorID = dr.DoctorID
GROUP BY dr.DoctorID ORDER BY Appointments DESC, dr.DoctorID;

-- Q15: medicines whose name contains the letter p
SELECT * FROM Pharmacy WHERE LOWER(MedicineName) LIKE '%p%';

-- Q17: departments with more than two doctors
SELECT d.DeptName, COUNT(*) AS Doctors
FROM Doctor dr JOIN Employee e ON e.EmployeeID = dr.EmployeeID
JOIN Department d ON d.DeptID = e.DeptID GROUP BY d.DeptID, d.DeptName HAVING COUNT(*) > 2;

-- Q18: doctors who have written medical records
SELECT DISTINCT dr.DoctorID, dr.Specialty
FROM Doctor dr JOIN Medical_Record m ON m.DoctorID = dr.DoctorID;

-- Q19: appointments of three patients
SELECT * FROM Appointment WHERE PatientFile IN ('001871', '002527', '002508');

-- Q20: patients with a last name starting with S and more than two appointments
SELECT p.PatientFile, p.FirstName, p.LastName, COUNT(*) AS Appointments
FROM Patient p JOIN Appointment a ON a.PatientFile = p.PatientFile
WHERE p.LastName LIKE 'S%' GROUP BY p.PatientFile, p.FirstName, p.LastName HAVING COUNT(*) > 2;

-- Q21: doctors in the Emergency department
SELECT dr.DoctorID, e.FirstName, e.LastName
FROM Doctor dr JOIN Employee e ON e.EmployeeID = dr.EmployeeID
JOIN Department d ON d.DeptID = e.DeptID WHERE d.DeptName = 'Emergency';

-- Q22: nurses on ward B2
SELECT n.NurseID, e.FirstName, e.LastName
FROM Nurse n JOIN Employee e ON e.EmployeeID = n.EmployeeID WHERE n.WardID = 'B2';

-- Q23: employees born in the 1980s
SELECT * FROM Employee WHERE BirthDate BETWEEN '1980-01-01' AND '1989-12-31';

-- Q24: average salary in Cardiology
SELECT ROUND(AVG(e.Salary), 2) AS AverageSalary
FROM Employee e JOIN Department d ON d.DeptID = e.DeptID WHERE d.DeptName = 'Cardiology';

-- Q25: departments whose name contains the letter t
SELECT * FROM Department WHERE LOWER(DeptName) LIKE '%t%';

-- Q26: employees who earn between 40,000 and 50,000
SELECT * FROM Employee WHERE Salary BETWEEN 40000 AND 50000;

-- Q27: number of different patients seen by each doctor
SELECT DoctorID, COUNT(DISTINCT PatientFile) AS Patients FROM Appointment GROUP BY DoctorID;

-- Q28: total billed to each patient who has a bill
SELECT PatientFile, SUM(Amount) AS TotalBilled FROM Bills GROUP BY PatientFile;

-- Q29: visitors of patients whose file number starts with 002
SELECT * FROM Visitors WHERE PatientFile LIKE '002%';

-- Q30: patients who have not been discharged
SELECT p.PatientFile, p.FirstName, p.LastName, m.AdmissionDate
FROM Patient p JOIN Medical_Record m ON m.PatientFile = p.PatientFile WHERE m.DischargeDate IS NULL;

-- Q31: patients with psoriasis or eczema and their treatment
SELECT p.FirstName, p.LastName, m.Diagnosis, m.Treatment
FROM Patient p JOIN Medical_Record m ON m.PatientFile = p.PatientFile
WHERE m.Diagnosis IN ('Psoriasis', 'Eczema');

-- Q32: doctors in department D002
SELECT dr.* FROM Doctor dr JOIN Employee e ON e.EmployeeID = dr.EmployeeID WHERE e.DeptID = 'D002';

-- Q33: name of department D002, or a default if it does not exist
SELECT COALESCE((SELECT DeptName FROM Department WHERE DeptID = 'D002'), 'Unknown Department')
    AS DepartmentName;

-- Q34: employees above 50,000, or everyone if nobody earns that much
SELECT * FROM Employee
WHERE Salary > 50000 OR NOT EXISTS (SELECT 1 FROM Employee WHERE Salary > 50000);

-- Q39: employees whose first name starts with A
SELECT * FROM Employee WHERE FirstName LIKE 'A%';

-- Q40: patients with blood group O who are not O+
SELECT * FROM Patient WHERE BloodType LIKE 'O%' AND BloodType NOT LIKE '%+%';

-- Q41: prescriptions written by doctor DR07
SELECT * FROM Prescription WHERE DoctorID = 'DR07';

-- Q42: number of nurses in each ward
SELECT WardID, NurseCount FROM Ward_Nurse_Count;

-- Q43: names and e-mail addresses of all doctors
SELECT e.FirstName, e.LastName, e.Email
FROM Doctor dr JOIN Employee e ON e.EmployeeID = dr.EmployeeID;

-- Q44: highest salary
SELECT MAX(Salary) AS HighestSalary FROM Employee;

-- Q45: employees whose last name starts with Talal
SELECT * FROM Employee WHERE LastName LIKE 'Talal%';

-- Q47: doctors and their departments
SELECT e.FirstName, e.LastName, d.DeptName
FROM Doctor dr JOIN Employee e ON e.EmployeeID = dr.EmployeeID
JOIN Department d ON d.DeptID = e.DeptID;

-- Q48: medical records with a blood pressure diagnosis
SELECT * FROM Medical_Record WHERE Diagnosis = 'Blood pressure';

-- Q49: employees from highest to lowest salary
SELECT FirstName, LastName, Salary FROM Employee ORDER BY Salary DESC;

-- Q50: names of all nurses
SELECT e.FirstName, e.LastName FROM Nurse n JOIN Employee e ON e.EmployeeID = n.EmployeeID;

-- Q51: patients prescribed a medicine that costs more than the average
SELECT DISTINCT p.PatientFile, p.FirstName, p.LastName
FROM Patient p JOIN Prescription r ON r.PatientFile = p.PatientFile
JOIN Pharmacy m ON m.MedicineID = r.MedicineID WHERE m.Price > (SELECT AVG(Price) FROM Pharmacy);

-- Q52: appointments with the patient's name
SELECT a.*, p.FirstName, p.LastName
FROM Appointment a JOIN Patient p ON p.PatientFile = a.PatientFile;

-- Q54: ward and name of every room
SELECT WardID, RoomName FROM Room;

-- Q55: employees with a salary band
SELECT FirstName, LastName, Salary,
    CASE WHEN Salary >= 80000 THEN 'High' WHEN Salary >= 45000 THEN 'Medium' ELSE 'Low' END AS Band
FROM Employee;

-- Q56: visits to room R002 between 08:00 and 12:00
SELECT * FROM Visitors WHERE RoomID = 'R002' AND VisitTime BETWEEN '08:00' AND '12:00';

-- Q60: patients who had an appointment in room R018
SELECT DISTINCT p.* FROM Patient p JOIN Appointment a ON a.PatientFile = p.PatientFile
WHERE a.RoomID = 'R018';
