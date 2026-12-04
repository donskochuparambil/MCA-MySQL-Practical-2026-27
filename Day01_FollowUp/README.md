# Day01_Followup

## 1. Description
This is based on managing and querying a College Database using MySQL. It demonstrates various SQL operations used to insert, update, delete, modify, and retrieve data from database tables.

## 2. Database Name
`college_db`

## 3. Tables Used
The database consists of the following tables:

- department – Stores department details such as department name and building.
- student – Stores student information such as name, email, age, admission date, and department ID.
- course – Stores course details such as course name, course code, duration, fee, and status.

## 4. Operations Performed

### Part A: Populating the Database
- Inserted additional department records.
- Inserted additional student records.
- Inserted course records.

### Part B: Modifying Data
- Updated the department of a student.
- Increased the fees of all courses by 10%.
- Deleted a student record.
- Practiced safe deletion using foreign key constraints.

### Part C: Altering Table Structure
- Added a `phone_number` column to the student table.
- Modified the `student_name` column size from VARCHAR(60) to VARCHAR(100).
- Dropped the `building` column from the department table.

### Part D: Querying Data
- Used WHERE conditions with AND.
- Used LIKE for pattern matching.
- Used ORDER BY for sorting records.
- Used COUNT() to count students.
- Used AVG() to calculate average age.
- Used GROUP BY to count students in each department.
- Used INNER JOIN to display student details along with department names.

## 5. Technologies Used
- Database Management System: MySQL
- Language: SQL
- Tool: MySQL Command Line / MySQL Workbench


## 6. Expected Learning Outcomes
- Understand INSERT, UPDATE, and DELETE operations.
- Learn to modify table structures using ALTER TABLE.
- Retrieve records using filtering and sorting conditions.
- Perform aggregate calculations using COUNT() and AVG().
- Group records using GROUP BY.
- Retrieve related information using INNER JOIN.

## 7. Conclusion
This exercise provides practical experience in managing a college database using MySQL. It helps develop an understanding of SQL data manipulation, table modification, constraints, and data retrieval operations.



Day01_MySQL_Basics continuation of 05_constraint_testing

USE college_db;

-- Experiment 1 – Duplicate Primary Key
INSERT INTO student
(student_id, student_name, email, age, admission_date, status, department_id)
VALUES
(1, 'Arjun', 'arjun@gmail.com', 21, '2026-12-04', 'Active', 1);

-- Experiment 2 – NULL in a NOT NULL Column
INSERT INTO student
(student_id,student_name, email, age, admission_date, status, department_id)
VALUES
(NULL,'test1', 'test1@gmail.com', 20, '2026-12-04', 'Active', 1);

-- Experiment 3 – Duplicate Email
INSERT INTO student
(student_name, email, age, admission_date, status, department_id)
VALUES
('Rahul', 'arun@gmail.com', 22, '2026-12-04', 'Active', 1);

-- Experiment 4 – CHECK Constraint Violation
INSERT INTO student
(student_name, email, age, admission_date, status, department_id)
VALUES
('Anu', 'anu@gmail.com', 15, '2026-12-04', 'Active', 1);

-- Experiment 5 – FOREIGN KEY Violation
INSERT INTO student
(student_name, email, age, admission_date, status, department_id)
VALUES
('Vishnu', 'vishnu@gmail.com', 21, '2026-12-04', 'Active', 99);

-- Experiment 6 – DEFAULT Constraint
INSERT INTO student
(student_name, email, age, admission_date, department_id)
VALUES
('Neha', 'neha@gmail.com', 22, '2026-12-04', 1);

SELECT * FROM student;