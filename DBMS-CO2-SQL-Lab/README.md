# DBMS CO2 – Scenario-Based SQL Practice

## College Student Training and Placement Management System

**Course:** Database Management Systems (DBMS)  
**Module:** CO2 – DML Commands and Basic SELECT Statements  
**Database:** MySQL  
**Language:** SQL

---

## 1. Project Overview

This folder contains SQL practical exercises based on a College Student Training and Placement Management System.

The system is designed to manage student information, training programmes, programme registrations, and scholarship-eligible students.

The practical exercises demonstrate how SQL commands can be used to insert, update, delete, and retrieve records from a relational database.

It also covers transaction management and different conditions used to retrieve specific records.

## 2. Database Tables

The database consists of the following four tables:

| Table Name | Description |
|---|---|
| `Students` | Stores student details such as name, gender, department, semester, CGPA, and city. |
| `TrainingPrograms` | Stores training programme details, including programme name, trainer, fee, and duration. |
| `Registrations` | Stores student registrations for training programmes, including registration date, status, and score. |
| `ScholarshipStudents` | Stores details of students who meet the scholarship eligibility criteria. |

### Table Relationships

- Each student can register for multiple training programmes.
- Each training programme can have registrations from multiple students.
- The `Registrations` table connects the `Students` and `TrainingPrograms` tables using foreign keys.
- The `ScholarshipStudents` table stores eligible student details separately.

## 3. Practical Activities

The repository contains 21 SQL files. Each file focuses on a specific SQL concept or operation.

| No. | SQL File | Description |
|---:|---|---|
| 0 | `activity_0_creating_tables.sql` | Create the four database tables with primary key and foreign key constraints. |
| 1 | `activity_1_inserting_records.sql` | Insert student, training programme, and registration records. |
| 2 | `activity_2_updating_student_details.sql` | Update student details, programme fees, and registration information. |
| 3 | `activity_3_deleting_records.sql` | Delete selected records and observe foreign key restrictions. |
| 4 | `activity_4_inserting_records_using_a_subquery.sql` | Insert scholarship-eligible students using `INSERT INTO ... SELECT`. |
| 5 | `activity_5_using_commit.sql` | Save database changes permanently using `COMMIT`. |
| 6 | `activity_6_using_rollback.sql` | Undo database changes using `ROLLBACK`. |
| 7 | `activity_7_simple_select_statements.sql` | Retrieve records using basic `SELECT` statements. |
| 8 | `activity_8_arithmetic_operations.sql` | Perform arithmetic operations in SQL queries. |
| 9 | `activity_9_using_distinct.sql` | Retrieve unique values using `DISTINCT`. |
| 10 | `activity_10_comparison_operators.sql` | Filter records using comparison operators. |
| 11 | `activity_11_using_between.sql` | Retrieve records within a specified range using `BETWEEN`. |
| 12 | `activity_12_using_in.sql` | Filter records using the `IN` operator. |
| 13 | `activity_13_using_all.sql` | Use the `ALL` operator with subqueries. |
| 14 | `activity_14_using_like.sql` | Search records using pattern matching with `LIKE`. |
| 15 | `activity_15_checking_null_values.sql` | Identify missing and non-missing values using `IS NULL` and `IS NOT NULL`. |
| 16 | `activity_16_using_and.sql` | Retrieve records satisfying multiple conditions using `AND`. |
| 17 | `activity_17_using_or.sql` | Retrieve records satisfying at least one condition using `OR`. |
| 18 | `activity_18_using_not.sql` | Exclude records using the `NOT` operator. |
| 19 | `activity_19_combining_logical_operators.sql` | Combine logical operators in SQL queries. |
| 20 | `activity_20_placement_management_challenge.sql` | Apply SQL concepts to solve a consolidated placement management scenario. |

## 4. Technologies Used

- **Database Management System:** MySQL
- **Query Language:** SQL


## 5. How to Execute the SQL Files

Follow these steps to execute the practical exercises:

1. Open MySQL Workbench or the MySQL command-line client.
2. Create or select the database.
3. Execute `activity_0_creating_tables.sql` to create the required tables.
4. Execute the SQL files in numerical order, starting with Activity 1.
5. Observe the output after executing each activity.
6. Verify the changes using suitable `SELECT` statements.



## 6. Key SQL Concepts Covered

The practical exercises cover the following SQL concepts:

- Data Manipulation Language (DML)
- `INSERT`, `UPDATE`, and `DELETE`
- `SELECT` statements
- Arithmetic operators
- `DISTINCT`
- Comparison operators
- `BETWEEN`, `IN`, `ALL`, and `LIKE`
- NULL value checking
- Logical operators: `AND`, `OR`, and `NOT`
- Subqueries
- Transaction control: `COMMIT` and `ROLLBACK`
- Primary key and foreign key constraints


## 7. Screenshots of Practical Execution

Screenshots of SQL queries and their corresponding outputs are provided below as evidence of practical execution.

### Activity 0 – Creating Tables
<img width="756" height="906" alt="Screenshot 2026-12-14 094705" src="https://github.com/user-attachments/assets/d4a5c6c4-2511-4144-a46f-9021da7f3b88" />


### Activity 1 – Inserting Records
<img width="957" height="672" alt="Screenshot 2026-12-14 102302" src="https://github.com/user-attachments/assets/72d21d0c-af0e-4b7f-beff-33c0743401c5" />
<img width="767" height="571" alt="Screenshot 2026-12-14 102327" src="https://github.com/user-attachments/assets/22161fe3-cba7-48d8-9576-c1d6ce0ea810" />
<img width="847" height="628" alt="Screenshot 2026-12-14 102342" src="https://github.com/user-attachments/assets/e475d8fd-9a11-496f-b75a-95186ebe3703" />


### Activity 2 – Updating Student Details
<img width="902" height="511" alt="Screenshot 2026-12-15 175444" src="https://github.com/user-attachments/assets/5fa4c778-0c8a-42d1-b376-7d3988b7bf04" />
<img width="821" height="531" alt="Screenshot 2026-12-15 175505" src="https://github.com/user-attachments/assets/b36c8620-6609-4d0e-a0e5-7d825254750f" />
<img width="872" height="608" alt="Screenshot 2026-12-15 175527" src="https://github.com/user-attachments/assets/4e603529-bc84-433b-97a0-64801eadb7f3" />


### Activity 3 – Deleting Records
<img width="922" height="936" alt="Screenshot 2026-12-15 175715" src="https://github.com/user-attachments/assets/da53791d-fffe-4207-93e9-2a28a39ac9b5" />
<img width="821" height="573" alt="Screenshot 2026-12-15 175841" src="https://github.com/user-attachments/assets/1ad84750-57df-4a57-8351-0be635dd6e96" />


### Activity 4 – Inserting Records Using a Subquery
<img width="922" height="940" alt="Screenshot 2026-12-15 175949" src="https://github.com/user-attachments/assets/6635b8bd-5a3e-4854-a1a9-8e0698e12b57" />
<img width="821" height="595" alt="Screenshot 2026-12-15 180009" src="https://github.com/user-attachments/assets/328300a6-166c-43b2-b493-4e7605232d3d" />


### Activity 5 – Using COMMIT
<img width="711" height="447" alt="Screenshot 2026-12-15 180202" src="https://github.com/user-attachments/assets/32676bb6-4398-492f-b866-5a0658e2b64d" />
<img width="582" height="423" alt="Screenshot 2026-12-15 180245" src="https://github.com/user-attachments/assets/2b4f531a-3437-41f0-80f7-0abca4e757d7" />
<img width="617" height="477" alt="Screenshot 2026-12-15 180255" src="https://github.com/user-attachments/assets/9c8a5997-a32b-4c8a-ad36-bedf6d4d83d8" />


### Activity 6 – Using ROLLBACK
<img width="883" height="930" alt="Screenshot 2026-12-15 180438" src="https://github.com/user-attachments/assets/9ba96b91-70cc-4d74-a981-6af4663d853f" />


### Activity 7 – Simple SELECT Statements
<img width="935" height="927" alt="Screenshot 2026-12-15 180511" src="https://github.com/user-attachments/assets/cdf8c035-2e86-449f-a3e9-2bc8c862f8b6" />


### Activity 8 – Arithmetic Operations
<img width="928" height="922" alt="Screenshot 2026-12-15 180555" src="https://github.com/user-attachments/assets/06c07a36-8396-44e5-a786-c39fd73f4b99" />


### Activity 9 – Using DISTINCT
<img width="708" height="676" alt="Screenshot 2026-12-15 180751" src="https://github.com/user-attachments/assets/2938d81b-05f0-4acc-95bf-252a155450ee" />


### Activity 10 – Comparison Operators
<img width="880" height="902" alt="Screenshot 2026-12-15 180835" src="https://github.com/user-attachments/assets/17fbe95a-a546-46b1-ad11-0c2500161d0e" />


### Activity 11 – Using BETWEEN
<img width="910" height="920" alt="Screenshot 2026-12-15 180907" src="https://github.com/user-attachments/assets/6787237e-e679-457b-b228-365fc767e366" />


### Activity 12 – Using IN
<img width="842" height="890" alt="Screenshot 2026-12-15 180946" src="https://github.com/user-attachments/assets/d9a1cdf3-a214-4a4e-9eec-adbc68342962" />


### Activity 13 – Using ALL
<img width="872" height="927" alt="Screenshot 2026-12-15 181041" src="https://github.com/user-attachments/assets/294dc406-c23c-4825-a44d-8a0498487355" />


### Activity 14 – Using LIKE
<img width="788" height="457" alt="Screenshot 2026-12-15 181117" src="https://github.com/user-attachments/assets/f6d81dc6-2fea-4d8a-bdab-b9973c6c8a8a" />


### Activity 15 – Checking NULL Values
<img width="732" height="653" alt="Screenshot 2026-12-15 181159" src="https://github.com/user-attachments/assets/51309637-d51f-4a56-aa64-5b6e3d18c5c1" />


### Activity 16 – Using AND
<img width="723" height="476" alt="Screenshot 2026-12-15 181302" src="https://github.com/user-attachments/assets/1e7c351a-7373-4902-84e8-05389de87559" />


### Activity 17 – Using OR
<img width="777" height="607" alt="Screenshot 2026-12-15 181332" src="https://github.com/user-attachments/assets/b077379d-c2f9-4720-a4fc-4e61272ab359" />


### Activity 18 – Using NOT
<img width="738" height="633" alt="Screenshot 2026-12-15 181412" src="https://github.com/user-attachments/assets/42431005-b8c4-4da0-a45b-82de744d8a2f" />


### Activity 19 – Combining Logical Operators
<img width="797" height="462" alt="Screenshot 2026-12-15 181500" src="https://github.com/user-attachments/assets/825a1541-babd-4608-af7c-bd5729ee8874" />


### Activity 20 – Placement Management Challenge
<img width="847" height="625" alt="Screenshot 2026-12-15 181618" src="https://github.com/user-attachments/assets/bebe5b5d-e725-435b-ac4a-9c64f0033a5f" />


## 8. Learning Outcomes

After completing these practical exercises, the following skills are developed:

- Creating and manipulating records in relational database tables.
- Retrieving information using different SQL queries.
- Applying conditions and logical operators to filter data.
- Using subqueries to perform data operations.
- Understanding transaction management using `COMMIT` and `ROLLBACK`.
- Maintaining relationships and data integrity using primary keys and foreign keys.

