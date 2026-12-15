-- Activity 18: Using NOT
-- Objective: Retrieve records that do not satisfy a specified condition.

SELECT * FROM Students
WHERE NOT Department = 'MCA';

SELECT * FROM Registrations
WHERE NOT Status = 'Cancelled';

SELECT * FROM Students
WHERE CGPA NOT BETWEEN 6.0 AND 8.0;

SELECT * FROM Students
WHERE City NOT IN ('Kottayam', 'Idukki');

SELECT * FROM TrainingPrograms
WHERE Fee NOT BETWEEN 3000 AND 8000;
