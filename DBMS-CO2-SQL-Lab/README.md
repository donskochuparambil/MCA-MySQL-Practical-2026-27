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
![Activity 0 Output](screenshots/activity_0.png)

### Activity 1 – Inserting Records
![Activity 1 Output](screenshots/activity_1.png)

### Activity 2 – Updating Student Details
![Activity 2 Output](screenshots/activity_2.png)

### Activity 3 – Deleting Records
![Activity 3 Output](screenshots/activity_3.png)

### Activity 4 – Inserting Records Using a Subquery
![Activity 4 Output](screenshots/activity_4.png)

### Activity 5 – Using COMMIT
![Activity 5 Output](screenshots/activity_5.png)

### Activity 6 – Using ROLLBACK
![Activity 6 Output](screenshots/activity_6.png)

### Activity 7 – Simple SELECT Statements
![Activity 7 Output](screenshots/activity_7.png)

### Activity 8 – Arithmetic Operations
![Activity 8 Output](screenshots/activity_8.png)

### Activity 9 – Using DISTINCT
![Activity 9 Output](screenshots/activity_9.png)

### Activity 10 – Comparison Operators
![Activity 10 Output](screenshots/activity_10.png)

### Activity 11 – Using BETWEEN
![Activity 11 Output](screenshots/activity_11.png)

### Activity 12 – Using IN
![Activity 12 Output](screenshots/activity_12.png)

### Activity 13 – Using ALL
![Activity 13 Output](screenshots/activity_13.png)

### Activity 14 – Using LIKE
![Activity 14 Output](screenshots/activity_14.png)

### Activity 15 – Checking NULL Values
![Activity 15 Output](screenshots/activity_15.png)

### Activity 16 – Using AND
![Activity 16 Output](screenshots/activity_16.png)

### Activity 17 – Using OR
![Activity 17 Output](screenshots/activity_17.png)

### Activity 18 – Using NOT
![Activity 18 Output](screenshots/activity_18.png)

### Activity 19 – Combining Logical Operators
![Activity 19 Output](screenshots/activity_19.png)

### Activity 20 – Placement Management Challenge
![Activity 20 Output](screenshots/activity_20.png)

## 8. Learning Outcomes

After completing these practical exercises, the following skills are developed:

- Creating and manipulating records in relational database tables.
- Retrieving information using different SQL queries.
- Applying conditions and logical operators to filter data.
- Using subqueries to perform data operations.
- Understanding transaction management using `COMMIT` and `ROLLBACK`.
- Maintaining relationships and data integrity using primary keys and foreign keys.

