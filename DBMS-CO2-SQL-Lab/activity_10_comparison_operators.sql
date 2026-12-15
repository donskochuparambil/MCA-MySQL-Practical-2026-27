-- Activity 10: Comparison Operators
-- Objective: Filter records using comparison operators.

SELECT * FROM Students WHERE CGPA > 8.0;
SELECT * FROM Students WHERE CGPA < 6.0;
SELECT * FROM Students WHERE CGPA = 8.5;
SELECT * FROM Students WHERE CGPA <> 7.0;
SELECT * FROM Students WHERE CGPA >= 7.0;
SELECT * FROM Students WHERE CGPA <= 6.5;

SELECT * FROM TrainingPrograms WHERE Fee > 5000;
SELECT * FROM Registrations WHERE Score < 50;
