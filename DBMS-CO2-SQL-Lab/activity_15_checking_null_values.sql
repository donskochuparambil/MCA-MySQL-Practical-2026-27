-- Activity 15: Checking NULL Values
-- Objective: Retrieve records with NULL and non-NULL values.

SELECT * FROM Students WHERE City IS NULL;
SELECT * FROM Students WHERE City IS NOT NULL;

SELECT * FROM Registrations WHERE Score IS NULL;
SELECT * FROM Registrations WHERE Score IS NOT NULL;

-- This returns rows only if a student's CGPA is NULL.
SELECT * FROM Students WHERE CGPA IS NULL;
