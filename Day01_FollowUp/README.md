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
<img width="1916" height="1021" alt="Screenshot 2026-12-04 133227" src="https://github.com/user-attachments/assets/aed8f0e7-a0ad-4df0-b2f9-134db0d75aaf" />


## 4. Operations Performed

### Part A: Populating the Database
- Inserted additional department records.
<img width="1181" height="1023" alt="Screenshot 2026-12-04 133401" src="https://github.com/user-attachments/assets/5f30e9ee-904d-42aa-b9c1-ba9b78c43a62" />

- Inserted additional student records.
<img width="1177" height="1032" alt="Screenshot 2026-12-04 223247" src="https://github.com/user-attachments/assets/5a0be798-d376-4110-afca-515935fe8b99" />

- Inserted course records.
<img width="1197" height="1042" alt="Screenshot 2026-12-04 225354" src="https://github.com/user-attachments/assets/ccffe6e3-9bcb-4dce-a4ed-596d9a5d5d19" />


### Part B: Modifying Data
- Updated the department of a student.
<img width="1190" height="1011" alt="Screenshot 2026-12-04 231123" src="https://github.com/user-attachments/assets/dc55c749-dfc9-4839-83cb-9097f6c5a28c" />

- Increased the fees of all courses by 10%.
<img width="1187" height="1027" alt="Screenshot 2026-12-04 231201" src="https://github.com/user-attachments/assets/c671e150-70a8-4e53-833a-83e6956edb04" />

- Deleted a student record.
<img width="1186" height="1022" alt="Screenshot 2026-12-04 231211" src="https://github.com/user-attachments/assets/69fa147b-ae61-4794-b367-15eb747bc4c8" />

- Practiced safe deletion using foreign key constraints.
<img width="1192" height="1032" alt="Screenshot 2026-12-04 231224" src="https://github.com/user-attachments/assets/01ea5ac5-271c-4079-971c-e94061d5444f" />


### Part C: Altering Table Structure
- Added a `phone_number` column to the student table.
- Modified the `student_name` column size from VARCHAR(60) to VARCHAR(100).
<img width="1192" height="1033" alt="Screenshot 2026-12-04 231651" src="https://github.com/user-attachments/assets/a83bb790-2510-4bdf-9d83-1429177873ac" />

<img width="1196" height="1037" alt="Screenshot 2026-12-04 231722" src="https://github.com/user-attachments/assets/20fd62d4-c8d4-433a-9978-9fbdeb2d2f07" />

- Dropped the `building` column from the department table.
<img width="1177" height="1047" alt="Screenshot 2026-12-04 231706" src="https://github.com/user-attachments/assets/7c79cc39-1dd5-4e06-a7a2-365b86f5dd8f" />

<img width="1195" height="1018" alt="Screenshot 2026-12-04 231738" src="https://github.com/user-attachments/assets/703f6818-efc8-4823-af8d-3695ac3d639a" />


### Part D: Querying Data
- Used WHERE conditions with AND.
<img width="1185" height="1041" alt="Screenshot 2026-12-04 232307" src="https://github.com/user-attachments/assets/733f5cc8-91c5-4134-9ee3-4121b7d8c3e9" />

- Used LIKE for pattern matching.
<img width="1195" height="1036" alt="Screenshot 2026-12-04 232330" src="https://github.com/user-attachments/assets/23bdae4a-9f7f-48d2-bc8a-699c555b6359" />

- Used ORDER BY for sorting records.
<img width="1167" height="1042" alt="Screenshot 2026-12-04 232341" src="https://github.com/user-attachments/assets/169fe615-99c7-45f8-a523-8ccfe43b0cfc" />

- Used COUNT() to count students.
<img width="1195" height="1041" alt="Screenshot 2026-12-04 232349" src="https://github.com/user-attachments/assets/453a921b-a1e7-4387-ba06-3777e2f91a74" />

- Used AVG() to calculate average age.
<img width="1182" height="1020" alt="Screenshot 2026-12-04 232405" src="https://github.com/user-attachments/assets/151abb4d-88d2-482c-88a4-f1ac3728328f" />

- Used GROUP BY to count students in each department.
<img width="1207" height="1036" alt="Screenshot 2026-12-04 232429" src="https://github.com/user-attachments/assets/2a75ce4c-64a6-4256-a2a0-438e9f0b1f0c" />

- Used INNER JOIN to display student details along with department names.
<img width="1175" height="1037" alt="Screenshot 2026-12-04 232451" src="https://github.com/user-attachments/assets/028633fc-4d2a-4a4c-a532-b45094189a06" />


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
