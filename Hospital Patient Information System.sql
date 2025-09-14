create user receptionist identified by "Shadab@2609";
create database hospital;
use hospital;

CREATE TABLE Patients (PatientID INT PRIMARY KEY,Username VARCHAR(50) UNIQUE,FirstName VARCHAR(50),LastName VARCHAR(50),
    DOB DATE,Gender VARCHAR(10),Phone VARCHAR(15));
CREATE TABLE Doctors (DoctorID INT PRIMARY KEY,FirstName VARCHAR(50),LastName VARCHAR(50),Specialty VARCHAR(50),
    Phone VARCHAR(20));
CREATE TABLE Appointments (AppointmentID INT PRIMARY KEY,PatientID INT,DoctorID INT,AppointmentDate DATE,Status VARCHAR(20),
    FOREIGN KEY (PatientID) REFERENCES Patients(PatientID),FOREIGN KEY (DoctorID) REFERENCES Doctors(DoctorID));
CREATE TABLE Treatments (TreatmentID INT PRIMARY KEY,AppointmentID INT,Description VARCHAR(200),Cost DECIMAL(10,2),
    FOREIGN KEY (AppointmentID) REFERENCES Appointments(AppointmentID));

INSERT INTO Patients VALUES (1, 'ravi90',  'Ravi',  'Sharma', '1990-06-10', 'Male',   '9876543210');
INSERT INTO Patients VALUES (2, 'asha85',  'Asha',  'Patel',  '1985-03-15', 'Female', '9123456780');
INSERT INTO Patients VALUES (3, 'sahil92', 'Sahil', 'Khan',   '1992-11-20', 'Male',   '9999999999');
INSERT INTO Patients VALUES (4, 'meena88', 'Meena', 'Verma',  '1988-04-25', 'Female', '9812345678');
INSERT INTO Patients VALUES (5, 'arjun95', 'Arjun', 'Reddy',  '1995-07-12', 'Male',   '9823456789');
INSERT INTO Patients VALUES (6, 'fatima89','Fatima','Shaikh', '1989-02-17', 'Female', '9934567890');
INSERT INTO Patients VALUES (7, 'amit93',  'Amit',  'Joshi',  '1993-09-05', 'Male',   '9945678901');

INSERT INTO Doctors VALUES (101, 'Amit', 'Kumar', 'Cardiology',  '9898989898');
INSERT INTO Doctors VALUES (102, 'Neha', 'Singh', 'Dermatology', '9767676767');

INSERT INTO Appointments VALUES (1001, 1, 101, '2025-09-15', 'Scheduled');
INSERT INTO Appointments VALUES (1002, 2, 102, '2025-09-16', 'Completed');
INSERT INTO Appointments VALUES (1003, 3, 101, '2025-09-17', 'Scheduled');
INSERT INTO Appointments VALUES (1004, 4, 102, '2025-09-18', 'Cancelled');

INSERT INTO Treatments VALUES (2001, 1002, 'Skin Allergy Treatment', 1500.00);
INSERT INTO Treatments VALUES (2002, 1003, 'Heart Check-up',         2500.00);

ALTER TABLE Patients ADD Email VARCHAR(100);
ALTER TABLE Patients DROP COLUMN Email;
BEGIN;
INSERT INTO Patients VALUES (8, 'wronguser', 'Wrong', 'Data', '2020-01-01', 'Other', '0000000000');
ROLLBACK;
INSERT INTO Patients VALUES (8, 'neeraj91', 'Neeraj', 'Gupta', '1991-08-10', 'Male', '9956789012');
COMMIT;

GRANT SELECT ON Patients TO receptionist;
GRANT INSERT ON Appointments TO receptionist;
REVOKE INSERT ON Appointments FROM receptionist;
CREATE ROLE doctor_role;
GRANT SELECT, INSERT, UPDATE ON Treatments TO doctor_role;
GRANT doctor_role TO DoctorUser;
REVOKE doctor_role FROM DoctorUser;
SELECT * FROM Patients;
SELECT * FROM Doctors;
SELECT * FROM Appointments;
SELECT * FROM Treatments;


