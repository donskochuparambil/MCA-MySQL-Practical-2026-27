-- Activity 0: creating tables
-- Scenario: College Student Training and Placement Management System.

CREATE DATABASE CollegePlacementDB;
USE CollegePlacementDB;

CREATE TABLE Students (
    StudentID INT PRIMARY KEY,
    StudentName VARCHAR(100) NOT NULL,
    Gender VARCHAR(10),
    Department VARCHAR(50),
    Semester INT,
    CGPA DECIMAL(3,2),
    City VARCHAR(50)
);

CREATE TABLE TrainingPrograms (
    ProgramID INT PRIMARY KEY,
    ProgramName VARCHAR(100) NOT NULL,
    Trainer VARCHAR(100),
    Fee DECIMAL(10,2),
    Duration VARCHAR(30)
);

CREATE TABLE Registrations (
    RegistrationID INT PRIMARY KEY,
    StudentID INT,
    ProgramID INT,
    RegistrationDate DATE,
    Status VARCHAR(20),
    Score DECIMAL(5,2),

    FOREIGN KEY (StudentID) REFERENCES Students(StudentID),
    FOREIGN KEY (ProgramID) REFERENCES TrainingPrograms(ProgramID)
);

CREATE TABLE ScholarshipStudents (
    StudentID INT PRIMARY KEY,
    StudentName VARCHAR(100),
    Department VARCHAR(50),
    CGPA DECIMAL(3,2)
);

SHOW TABLES;
