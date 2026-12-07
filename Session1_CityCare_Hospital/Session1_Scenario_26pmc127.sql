
/*
--------------------------------------------------
Course       : MySQL Practical
Session      : Scenario-Based Database Design
Topic        : CityCare Hospital Database
Database     : citycare_db
Author       : Your Name
Register No  : Your Register Number
Date         : 07-12-2026
--------------------------------------------------

Purpose:
To create a relational database for CityCare Hospital
to manage departments, doctors, patients and appointments.

Constraints used:
1. PRIMARY KEY
2. AUTO_INCREMENT
3. NOT NULL
4. UNIQUE
5. FOREIGN KEY
6. CHECK
7. DEFAULT
*/


-- STEP 1: DATABASE CREATION

CREATE DATABASE IF NOT EXISTS citycare_db;

USE citycare_db;

SELECT DATABASE();


-- STEP 2: DEPARTMENT TABLE CREATION

-- Stores hospital department details

CREATE TABLE department (
    department_id INT PRIMARY KEY AUTO_INCREMENT,

    department_name VARCHAR(50) NOT NULL UNIQUE,

    floor_number INT NOT NULL
);


-- STEP 3: DOCTOR TABLE CREATION

-- Stores doctor details.
-- Every doctor must belong to exactly one department.

CREATE TABLE doctor (
    doctor_id INT PRIMARY KEY AUTO_INCREMENT,

    medical_reg_no VARCHAR(30) NOT NULL UNIQUE,

    doctor_name VARCHAR(100) NOT NULL,

    specialization VARCHAR(60) NOT NULL,

    email VARCHAR(100) NOT NULL UNIQUE,

    department_id INT NOT NULL,

    FOREIGN KEY (department_id)
    REFERENCES department(department_id)
);


-- STEP 4: PATIENT TABLE CREATION

-- Stores patient personal information.
-- Blood group is restricted to standard blood groups.
-- Phone number must be unique.

CREATE TABLE patient (
    patient_id INT PRIMARY KEY AUTO_INCREMENT,

    patient_name VARCHAR(100) NOT NULL,

    date_of_birth DATE NOT NULL,

    phone_number VARCHAR(15) NOT NULL UNIQUE,

    blood_group VARCHAR(3) NOT NULL,

    CHECK (
        blood_group IN (
            'A+', 'A-', 'B+', 'B-',
            'AB+', 'AB-', 'O+', 'O-'
        )
    )
);


-- STEP 5: APPOINTMENT TABLE CREATION

-- Stores appointment details.
-- Each appointment connects one patient and one doctor.
-- Appointment status defaults to Scheduled.

CREATE TABLE appointment (
    appointment_id INT PRIMARY KEY AUTO_INCREMENT,

    appointment_datetime DATETIME NOT NULL,

    doctor_id INT NOT NULL,

    patient_id INT NOT NULL,

    status VARCHAR(20) NOT NULL DEFAULT 'Scheduled',

    FOREIGN KEY (doctor_id)
    REFERENCES doctor(doctor_id),

    FOREIGN KEY (patient_id)
    REFERENCES patient(patient_id),

    CHECK (
        status IN ('Scheduled', 'Completed', 'Cancelled')
    )
);


-- STEP 6: VERIFY TABLE STRUCTURES

-- Display all tables in the database
SHOW TABLES;

-- Display department table structure
DESCRIBE department;

-- Display doctor table structure
DESCRIBE doctor;

-- Display patient table structure
DESCRIBE patient;

-- Display appointment table structure
DESCRIBE appointment;


-- STEP 7: INSERT SAMPLE DEPARTMENT RECORDS

INSERT INTO department (department_name, floor_number)
VALUES
('Cardiology', 2),
('Pediatrics', 3);


-- STEP 8: INSERT SAMPLE DOCTOR RECORDS

INSERT INTO doctor
(medical_reg_no, doctor_name, specialization, email, department_id)
VALUES
('MED1001', 'Dr. Arun Kumar', 'Cardiologist',
 'arun@citycare.com', 1),

('MED1002', 'Dr. Meera Nair', 'Pediatrician',
 'meera@citycare.com', 2);


-- STEP 9: INSERT SAMPLE PATIENT RECORDS

INSERT INTO patient
(patient_name, date_of_birth, phone_number, blood_group)
VALUES
('Rahul Menon', '1998-05-15', '9876543210', 'A+'),

('Anjali Thomas', '2001-08-20', '9876543211', 'O-');


-- STEP 10: INSERT SAMPLE APPOINTMENT RECORDS

INSERT INTO appointment
(appointment_datetime, doctor_id, patient_id)
VALUES
('2026-12-10 10:00:00', 1, 1),

('2026-12-11 11:30:00', 2, 2);


-- STEP 11: VERIFY INSERTED RECORDS

-- Display all department records
SELECT * FROM department;

-- Display all doctor records
SELECT * FROM doctor;

-- Display all patient records
SELECT * FROM patient;

-- Display all appointment records
SELECT * FROM appointment;


-- STEP 12: TEST CONSTRAINTS

/*
EXPERIMENT 1:
Try inserting a doctor with a department_id
that does not exist.

Expected result:
ERROR - FOREIGN KEY constraint violation.

Reason:
The department_id must refer to an existing
record in the department table.
*/

INSERT INTO doctor
(medical_reg_no, doctor_name, specialization, email, department_id)
VALUES
('MED1003', 'Dr. Kiran Das', 'Orthopedic Surgeon',
 'kiran@citycare.com', 99);


/*
EXPERIMENT 2:
Try inserting a patient with an invalid blood group.

Expected result:
ERROR - CHECK constraint violation.

Reason:
'C+' is not included in the permitted blood groups.
*/

INSERT INTO patient
(patient_name, date_of_birth, phone_number, blood_group)
VALUES
('Vishnu Raj', '1999-04-12', '9876543212', 'C+');


/*
EXPERIMENT 3:
Try inserting two patients with the same phone number.

Expected result:
ERROR - UNIQUE constraint violation.

Reason:
The phone_number column does not allow duplicate values.
*/

INSERT INTO patient
(patient_name, date_of_birth, phone_number, blood_group)
VALUES
('Person One', '1997-03-10', '9876543213', 'B+');

INSERT INTO patient
(patient_name, date_of_birth, phone_number, blood_group)
VALUES
('Person Two', '1996-07-18', '9876543213', 'AB+');


/*
EXPERIMENT 4:
Try inserting a doctor without providing a name.

Expected result:
ERROR - NOT NULL constraint violation.

Reason:
The doctor_name column is defined as NOT NULL.
Therefore, a doctor name must be provided.
*/

INSERT INTO doctor
(medical_reg_no, specialization, email, department_id)
VALUES
('MED1004', 'Neurologist', 'neuro@citycare.com', 1);



