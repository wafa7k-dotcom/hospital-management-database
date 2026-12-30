-- Statements that change data or tables. They run in this order.

-- Q2: remove visitors of room R018 who came after 09:30
DELETE FROM Visitors WHERE RoomID = 'R018' AND VisitTime > '09:30';

-- Q16: change the diagnosis and treatment of patient 001098
UPDATE Medical_Record SET Diagnosis = 'Dermatitis', Treatment = 'Updated cream'
WHERE PatientFile = '001098';

-- Q35: delete visitor 001
DELETE FROM Visitors WHERE VisitorNo = '001';

-- Q36: move visitor 002 to 11:00
UPDATE Visitors SET VisitTime = '11:00' WHERE VisitorNo = '002';

-- Q58: change the price of a medicine
UPDATE Pharmacy SET Price = 6.25 WHERE MedicineID = 'M001';

-- Q59: delete all bills of patient 002760
DELETE FROM Bills WHERE PatientFile = '002760';

-- Q53: add an address column to Employee
ALTER TABLE Employee ADD COLUMN Address TEXT;

-- Q14: rename LastName to Surname in Employee
ALTER TABLE Employee RENAME COLUMN LastName TO Surname;

-- Q57: rename Visitors to Guests
ALTER TABLE Visitors RENAME TO Guests;
