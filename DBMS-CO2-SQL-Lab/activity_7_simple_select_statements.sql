-- Activity 7: Simple SELECT Statements
-- Objective: Retrieve records from the tables using SELECT statements.

-- Display all records.
SELECT * FROM Students;
SELECT * FROM TrainingPrograms;
SELECT * FROM Registrations;

-- Display selected columns.
SELECT StudentName, Department, CGPA FROM Students;
SELECT ProgramName, Fee FROM TrainingPrograms;
SELECT StudentID, ProgramID, Status FROM Registrations;

-- Use meaningful column aliases.
SELECT StudentName AS `Student Name`,
       CGPA AS `Grade Point Average`
FROM Students;
