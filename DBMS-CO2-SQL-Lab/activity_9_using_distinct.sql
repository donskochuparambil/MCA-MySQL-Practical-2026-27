-- Activity 9: Using DISTINCT
-- Objective: Display unique values from selected columns.

SELECT DISTINCT Department FROM Students;
SELECT DISTINCT City FROM Students;
SELECT DISTINCT Status FROM Registrations;
SELECT DISTINCT Semester FROM Students;

-- Unique combinations of Department and City.
SELECT DISTINCT Department, City
FROM Students;

-- Different programmes in which students have registered.
SELECT DISTINCT tp.ProgramName
FROM TrainingPrograms AS tp
JOIN Registrations AS r ON r.ProgramID = tp.ProgramID;
