-- Activity 14: Using LIKE
-- Objective: Search for records matching a specified pattern.

SELECT * FROM Students WHERE StudentName LIKE 'A%';
SELECT * FROM Students WHERE StudentName LIKE '%a';
SELECT * FROM Students WHERE StudentName LIKE '%an%';
SELECT * FROM Students WHERE StudentName LIKE '_a%';
SELECT * FROM TrainingPrograms WHERE ProgramName LIKE '%Java%';
SELECT * FROM Students WHERE StudentName LIKE '_____';
