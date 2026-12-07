# CityCare Hospital – Database Design and Implementation

## 1. Practical Information

- Course: MySQL Practical
- Session: Scenario-Based Database Design
- Topic: Database Design and Implementation
- Database Name: `citycare_db`
- Student Name: Your Name
- Register Number: Your Register Number
- Programme: MCA
- Academic Year: 2026–2027



## 2. Objective

To design and implement a relational database named `citycare_db` for CityCare Hospital using MySQL.

The database is developed to manage hospital departments, doctors, patients and appointments while maintaining data accuracy and consistency through appropriate constraints.



## 3. Database Tables

The database consists of four main tables:

 department - Stores department names and floor numbers. 
 doctor - Stores doctor details, specialization and department information. 
 patient - Stores patient personal details and blood groups. 
 appointment - Stores appointment date, time, doctor, patient and status. 



## 4. Constraints Implemented

The following SQL constraints are implemented:

 PRIMARY KEY - Uniquely identifies each record. 
 AUTO_INCREMENT - Automatically generates ID values. 
 NOT NULL - Prevents mandatory fields from having NULL values. 
 UNIQUE - Prevents duplicate values in specified columns. 
 FOREIGN KEY - Establishes relationships between tables. 
 CHECK - Restricts blood groups and appointment statuses to permitted values. 
 DEFAULT - Sets the default appointment status to 'Scheduled'. 

---

## 5. Database Relationships

- One department can have multiple doctors.
- Every doctor belongs to exactly one department.
- One doctor can have multiple appointments.
- One patient can book multiple appointments.
- Each appointment belongs to one doctor and one patient.

---

## 6. Sample Data

At least two records have been inserted into each table.

- Department: Cardiology, Pediatrics
- Doctor: Dr. Arun Kumar, Dr. Meera Nair
- Patient: Rahul Menon, Anjali Thomas
- Appointment: Two sample appointments with different doctors and patients.

---

## 7. Constraint Testing

The following experiments were performed to verify the database constraints.

| Experiment | Constraint Tested | Expected Result |
|---|---|---|
| Insert doctor with non-existing department ID | FOREIGN KEY | Error |
| Insert patient with invalid blood group ('C+') | CHECK | Error |
| Insert two patients with the same phone number | UNIQUE | Error on second insertion |
| Insert doctor without providing a name | NOT NULL | Error |

These experiments demonstrate that the database correctly enforces the defined constraints.


## 8. Execution Screenshots

The following screenshots provide evidence of database creation, table structures, data insertion and constraint testing.

### Screenshot 1 – Database Creation

Evidence of creating the `citycare_db` database and selecting it.





### Screenshot 2 – Department Table Structure

Evidence of the department table structure using the DESCRIBE command.



### Screenshot 3 – Doctor Table Structure

Evidence of the doctor table structure and foreign key.



### Screenshot 4 – Patient Table Structure

Evidence of the patient table structure and constraints.



### Screenshot 5 – Appointment Table Structure

Evidence of the appointment table structure and default status.



### Screenshot 6 – Inserted Records

Evidence of successful insertion of sample records into all four tables.



### Screenshot 7 – Constraint Testing

Evidence of testing the foreign key and CHECK constraints.



### Screenshot 8 – UNIQUE and NOT NULL Testing

Evidence of testing duplicate phone numbers and missing doctor names.



## 9. Conclusion

The CityCare Hospital database was successfully designed and implemented using MySQL.

All four tables were created with appropriate primary keys, foreign keys and integrity constraints. Sample records were inserted, and constraint testing was performed to verify data accuracy and consistency.

This practical helped develop an understanding of relational database design, table creation, constraints and referential integrity in MySQL.

---

## 10. Files Included

- `Session1_Scenario_RegisterNumber.sql` – Complete SQL script containing database creation, table creation, sample data insertion, verification and constraint testing.
- `README.md` – Practical description, database design details and execution evidence.

