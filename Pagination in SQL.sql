CREATE DATABASE hospitalrecords;
USE hospitalrecords;
CREATE TABLE Patient (
    PatientID INT PRIMARY KEY AUTO_INCREMENT,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    DateOfBirth DATE,
    Gender VARCHAR(10),
    ContactInfo VARCHAR(100)
);
CREATE TABLE Doctor (
    DoctorID INT PRIMARY KEY AUTO_INCREMENT,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Specialization VARCHAR(100),
    Phone VARCHAR(20),
    Email VARCHAR(100)
);
CREATE TABLE Appointment (
    AppointmentID INT PRIMARY KEY AUTO_INCREMENT,
    PatientID INT,
    DoctorID INT,
    AppointmentDate DATE,
    Reason VARCHAR(100),
    Status VARCHAR(20),

    FOREIGN KEY (PatientID) REFERENCES Patient(PatientID),
    FOREIGN KEY (DoctorID) REFERENCES Doctor(DoctorID)
);
CREATE TABLE MedicalRecord (
    RecordID INT PRIMARY KEY AUTO_INCREMENT,
    PatientID INT,
    Diagnosis VARCHAR(100),
    Treatment VARCHAR(100),
    RecordDate DATE,
    Notes TEXT,

    FOREIGN KEY (PatientID) REFERENCES Patient(PatientID)
);
CREATE TABLE Prescription (
    PrescriptionID INT PRIMARY KEY AUTO_INCREMENT,
    PatientID INT,
    DoctorID INT,
    Medication VARCHAR(100),
    Dosage VARCHAR(50),
    StartDate DATE,
    EndDate DATE,

    FOREIGN KEY (PatientID) REFERENCES Patient(PatientID),
    FOREIGN KEY (DoctorID) REFERENCES Doctor(DoctorID)
);
CREATE TABLE Billing (
    BillingID INT PRIMARY KEY AUTO_INCREMENT,
    PatientID INT,
    Amount DECIMAL(10,2),
    BillingDate DATE,
    Status VARCHAR(20),

    FOREIGN KEY (PatientID) REFERENCES Patient(PatientID)
);
INSERT INTO Patient
(FirstName, LastName, DateOfBirth, Gender, ContactInfo)
VALUES
('Aastha', 'Bastakoti', '2003-04-12', 'Male', '9810000001'),
('Sanjay', 'Maharjan', '1998-10-05', 'Male', '9810000002'),
('Mina', 'Khadka', '2001-06-18', 'Female', '9810000003'),
('Dipesh', 'Shrestha', '2000-09-25', 'Male', '9810000004'),
('Pemba', 'Sherpa', '1997-03-14', 'Male', '9810000005'),
('Sangita', 'Tamang', '2002-11-09', 'Female', '9810000006'),
('Roshan', 'Karki', '1996-07-21', 'Male', '9810000007'),
('Aayush', 'Pandey', '2001-01-30', 'Male', '9810000008'),
('Nisha', 'Ghale', '2004-05-17', 'Female', '9810000009'),
('Suman', 'Raut', '1999-12-02', 'Male', '9810000010');
INSERT INTO Doctor
(FirstName, LastName, Specialization, Phone, Email)
VALUES
('Sagar', 'Thapa', 'Cardiologist', '9811111111', 'sagar@gmail.com'),
('Ramesh', 'Maharjan', 'Dermatologist', '9822222222', 'ramesh@gmail.com'),
('Sunita', 'Gurung', 'Neurologist', '9833333333', 'sunita@gmail.com'),
('Aashish', 'Bhandari', 'Orthopedic', '9844444444', 'aashish@gmail.com'),
('Nisha', 'Sharma', 'Pediatrician', '9855555555', 'nisha@gmail.com'),
('Prabin', 'Shrestha', 'Dentist', '9866666666', 'prabin@gmail.com'),
('Mina', 'Tamang', 'Gynecologist', '9877777777', 'mina@gmail.com'),
('Kiran', 'Adhikari', 'ENT Specialist', '9888888888', 'kiran@gmail.com'),
('Alisha', 'Karki', 'Psychiatrist', '9899999999', 'alisha@gmail.com'),
('Dipesh', 'Rai', 'Surgeon', '9801010101', 'dipesh@gmail.com');
INSERT INTO Appointment
(PatientID, DoctorID, AppointmentDate, Reason, Status)
VALUES
(1, 1, '2026-05-18', 'Heart Checkup', 'Completed'),
(2, 2, '2026-05-19', 'Skin Allergy', 'Pending'),
(3, 3, '2026-05-20', 'Headache', 'Confirmed'),
(4, 4, '2026-05-21', 'Bone Pain', 'Completed'),
(5, 5, '2026-05-22', 'Child Fever', 'Pending'),
(6, 6, '2026-05-23', 'Tooth Pain', 'Confirmed'),
(7, 7, '2026-05-24', 'Pregnancy Checkup', 'Completed'),
(8, 8, '2026-05-25', 'Ear Infection', 'Pending'),
(9, 9, '2026-05-26', 'Anxiety', 'Confirmed'),
(10, 10, '2026-05-27', 'Surgery Consultation', 'Completed');
INSERT INTO MedicalRecord
(PatientID, Diagnosis, Treatment, RecordDate, Notes)
VALUES
(1, 'High Blood Pressure', 'Medication', '2026-05-18', 'Patient improving'),
(2, 'Skin Rash', 'Cream Treatment', '2026-05-19', 'Avoid dust'),
(3, 'Migraine', 'Painkillers', '2026-05-20', 'Need rest'),
(4, 'Fracture', 'Plaster', '2026-05-21', 'Follow-up after 2 weeks'),
(5, 'Viral Fever', 'Antibiotics', '2026-05-22', 'Drink more water'),
(6, 'Cavity', 'Dental Filling', '2026-05-23', 'Avoid sweets'),
(7, 'Pregnancy', 'Routine Checkup', '2026-05-24', 'Healthy condition'),
(8, 'Ear Infection', 'Ear Drops', '2026-05-25', 'Avoid cold drinks'),
(9, 'Stress Disorder', 'Therapy', '2026-05-26', 'Weekly sessions'),
(10, 'Appendicitis', 'Surgery', '2026-05-27', 'Operation successful');
INSERT INTO Prescription
(PatientID, DoctorID, Medication, Dosage, StartDate, EndDate)
VALUES
(1, 1, 'Atenolol', '1 tablet daily', '2026-05-18', '2026-06-18'),
(2, 2, 'Cetirizine', '2 tablets daily', '2026-05-19', '2026-05-26'),
(3, 3, 'Paracetamol', '1 tablet after meal', '2026-05-20', '2026-05-27'),
(4, 4, 'Calcium', '1 tablet daily', '2026-05-21', '2026-06-01'),
(5, 5, 'Azithromycin', '2 tablets daily', '2026-05-22', '2026-05-29'),
(6, 6, 'Ibuprofen', '1 tablet after meal', '2026-05-23', '2026-05-30'),
(7, 7, 'Iron Supplement', '1 capsule daily', '2026-05-24', '2026-06-24'),
(8, 8, 'Ear Drops', '3 drops daily', '2026-05-25', '2026-05-31'),
(9, 9, 'Fluoxetine', '1 capsule daily', '2026-05-26', '2026-06-26'),
(10, 10, 'Amoxicillin', '2 tablets daily', '2026-05-27', '2026-06-03');
INSERT INTO Billing
(PatientID, Amount, BillingDate, Status)
VALUES
(1, 5000.00, '2026-05-18', 'Paid'),
(2, 2500.00, '2026-05-19', 'Unpaid'),
(3, 3200.00, '2026-05-20', 'Paid'),
(4, 4500.00, '2026-05-21', 'Paid'),
(5, 2100.00, '2026-05-22', 'Pending'),
(6, 1800.00, '2026-05-23', 'Paid'),
(7, 6000.00, '2026-05-24', 'Unpaid'),
(8, 2700.00, '2026-05-25', 'Paid'),
(9, 3900.00, '2026-05-26', 'Pending'),
(10, 8000.00, '2026-05-27', 'Paid');
SELECT * FROM Patient;

SELECT * FROM Doctor;

SELECT * FROM Appointment;

SELECT * FROM MedicalRecord;

SELECT * FROM Prescription;

SELECT * FROM Billing;
SELECT
    PatientID,
    SUM(Amount) AS TotalAmount
FROM Billing
GROUP BY PatientID;
SELECT
    CONCAT(d.FirstName, ' ', d.LastName) AS DoctorName,
    COUNT(a.AppointmentID) AS AppointmentCount
FROM Doctor d
INNER JOIN Appointment a
ON d.DoctorID = a.DoctorID
GROUP BY d.DoctorID, d.FirstName, d.LastName;
SELECT
    AVG(Amount) AS AverageBilling
FROM Billing;
SELECT
    MAX(Amount) AS MaximumBill,
    MIN(Amount) AS MinimumBill
FROM Billing;
SELECT
    CONCAT(d.FirstName, ' ', d.LastName) AS DoctorName,
    COUNT(p.PrescriptionID) AS PrescriptionCount
FROM Doctor d
INNER JOIN Prescription p
ON d.DoctorID = p.DoctorID
GROUP BY d.DoctorID, d.FirstName, d.LastName
HAVING COUNT(p.PrescriptionID) > 2;
SELECT
    Diagnosis,
    COUNT(*) AS RecordCount
FROM MedicalRecord
GROUP BY Diagnosis;
SELECT
    CONCAT(p.FirstName, ' ', p.LastName) AS PatientName,
    m.Diagnosis
FROM Patient p
INNER JOIN MedicalRecord m
ON p.PatientID = m.PatientID;
SELECT
    a.AppointmentID,
    p.FirstName AS PatientFirstName,
    p.LastName AS PatientLastName,
    d.FirstName AS DoctorFirstName,
    d.LastName AS DoctorLastName,
    a.AppointmentDate,
    a.Status
FROM Appointment a
INNER JOIN Patient p
ON a.PatientID = p.PatientID
INNER JOIN Doctor d
ON a.DoctorID = d.DoctorID;
SELECT
    pr.Medication,
    CONCAT(p.FirstName, ' ', p.LastName) AS PatientName,
    CONCAT(d.FirstName, ' ', d.LastName) AS DoctorName
FROM Prescription pr
INNER JOIN Patient p
ON pr.PatientID = p.PatientID
INNER JOIN Doctor d
ON pr.DoctorID = d.DoctorID;
SELECT
    p.PatientID,
    CONCAT(p.FirstName, ' ', p.LastName) AS PatientName,
    b.BillingID,
    b.Amount,
    b.BillingDate,
    b.Status
FROM Patient p
LEFT JOIN Billing b
ON p.PatientID = b.PatientID;
SELECT
    d.DoctorID,
    CONCAT(d.FirstName, ' ', d.LastName) AS DoctorName,
    a.AppointmentID,
    a.AppointmentDate,
    a.Reason,
    a.Status
FROM Doctor d
LEFT JOIN Appointment a
ON d.DoctorID = a.DoctorID;
SELECT
    p.PatientID,
    CONCAT(p.FirstName, ' ', p.LastName) AS PatientName,
    SUM(b.Amount) AS TotalBill
FROM Patient p
INNER JOIN Billing b
ON p.PatientID = b.PatientID
GROUP BY p.PatientID, p.FirstName, p.LastName;
SELECT
    a.AppointmentDate,
    a.Reason,
    a.Status,
    p.Gender,
    p.ContactInfo
FROM Appointment a
INNER JOIN Patient p
ON a.PatientID = p.PatientID;
SELECT *
FROM Appointment
WHERE Status = 'Scheduled'
AND AppointmentDate > '2026-01-01';
SELECT *
FROM Patient
WHERE FirstName LIKE 'A%';
SELECT *
FROM Billing
WHERE Amount BETWEEN 500 AND 2000;
SELECT *
FROM Prescription
WHERE Medication IN ('Paracetamol', 'Ibuprofen', 'Amoxicillin');
SELECT *
FROM MedicalRecord
WHERE Treatment LIKE '%Surgery%'
OR Notes IS NOT NULL;
ALTER TABLE Patient
ADD BloodGroup VARCHAR(5);
ALTER TABLE Doctor
MODIFY Phone VARCHAR(20);
