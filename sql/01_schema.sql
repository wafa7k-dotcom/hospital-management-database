-- Hospital Management System: 14 tables (SQLite)

CREATE TABLE Department (
    DeptID    TEXT PRIMARY KEY,
    DeptName  TEXT NOT NULL UNIQUE
);

CREATE TABLE Employee (
    EmployeeID TEXT PRIMARY KEY,
    FirstName  TEXT NOT NULL,
    LastName   TEXT NOT NULL,
    Gender     TEXT NOT NULL CHECK (Gender IN ('F', 'M')),
    BirthDate  TEXT NOT NULL,
    Email      TEXT NOT NULL UNIQUE,
    Salary     REAL NOT NULL CHECK (Salary > 0),
    DeptID     TEXT NOT NULL REFERENCES Department (DeptID)
);

CREATE TABLE Doctor (
    DoctorID   TEXT PRIMARY KEY,
    EmployeeID TEXT NOT NULL UNIQUE REFERENCES Employee (EmployeeID),
    Specialty  TEXT NOT NULL
);

CREATE TABLE Ward (
    WardID   TEXT PRIMARY KEY,
    WardName TEXT NOT NULL,
    DeptID   TEXT NOT NULL REFERENCES Department (DeptID)
);

CREATE TABLE Nurse (
    NurseID    TEXT PRIMARY KEY,
    EmployeeID TEXT NOT NULL UNIQUE REFERENCES Employee (EmployeeID),
    WardID     TEXT NOT NULL REFERENCES Ward (WardID)
);

CREATE TABLE Staff (
    StaffID    TEXT PRIMARY KEY,
    EmployeeID TEXT NOT NULL UNIQUE REFERENCES Employee (EmployeeID),
    Role       TEXT NOT NULL
);

CREATE TABLE Patient (
    PatientFile TEXT PRIMARY KEY,
    FirstName   TEXT NOT NULL,
    LastName    TEXT NOT NULL,
    Gender      TEXT NOT NULL CHECK (Gender IN ('F', 'M')),
    BirthDate   TEXT NOT NULL,
    BloodType   TEXT NOT NULL
        CHECK (BloodType IN ('A+', 'A-', 'B+', 'B-', 'AB+', 'AB-', 'O+', 'O-'))
);

CREATE TABLE Room (
    RoomID   TEXT PRIMARY KEY,
    RoomName TEXT NOT NULL,
    WardID   TEXT NOT NULL REFERENCES Ward (WardID)
);

CREATE TABLE Appointment (
    AppointmentID   TEXT PRIMARY KEY,
    PatientFile     TEXT NOT NULL REFERENCES Patient (PatientFile),
    DoctorID        TEXT NOT NULL REFERENCES Doctor (DoctorID),
    RoomID          TEXT NOT NULL REFERENCES Room (RoomID),
    AppointmentDate TEXT NOT NULL,
    AppointmentTime TEXT NOT NULL,
    UNIQUE (DoctorID, AppointmentDate, AppointmentTime)
);

CREATE TABLE Pharmacy (
    MedicineID     TEXT PRIMARY KEY,
    MedicineName   TEXT NOT NULL,
    Price          REAL NOT NULL CHECK (Price >= 0),
    StockQuantity  INTEGER NOT NULL CHECK (StockQuantity >= 0),
    ReorderLevel   INTEGER NOT NULL CHECK (ReorderLevel >= 0),
    ExpirationDate TEXT NOT NULL
);

CREATE TABLE Prescription (
    PrescriptionID   TEXT PRIMARY KEY,
    PatientFile      TEXT NOT NULL REFERENCES Patient (PatientFile),
    DoctorID         TEXT NOT NULL REFERENCES Doctor (DoctorID),
    MedicineID       TEXT NOT NULL REFERENCES Pharmacy (MedicineID),
    PrescriptionDate TEXT NOT NULL,
    Dosage           TEXT NOT NULL
);

CREATE TABLE Medical_Record (
    RecordID      TEXT PRIMARY KEY,
    PatientFile   TEXT NOT NULL REFERENCES Patient (PatientFile),
    DoctorID      TEXT NOT NULL REFERENCES Doctor (DoctorID),
    Diagnosis     TEXT NOT NULL,
    Treatment     TEXT NOT NULL,
    AdmissionDate TEXT NOT NULL,
    DischargeDate TEXT,
    CHECK (DischargeDate IS NULL OR DischargeDate >= AdmissionDate)
);

CREATE TABLE Bills (
    BillID      TEXT PRIMARY KEY,
    PatientFile TEXT NOT NULL REFERENCES Patient (PatientFile),
    Amount      REAL NOT NULL CHECK (Amount >= 0),
    BillDate    TEXT NOT NULL
);

CREATE TABLE Visitors (
    VisitorNo   TEXT PRIMARY KEY,
    VisitorName TEXT NOT NULL,
    PatientFile TEXT NOT NULL REFERENCES Patient (PatientFile),
    RoomID      TEXT NOT NULL REFERENCES Room (RoomID),
    VisitDate   TEXT NOT NULL,
    VisitTime   TEXT NOT NULL
);
