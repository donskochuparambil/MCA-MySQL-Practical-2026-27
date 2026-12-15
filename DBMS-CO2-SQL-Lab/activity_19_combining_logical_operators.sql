-- Activity 19: Combining Logical Operators
-- Objective: Combine AND, OR, and NOT to create complex conditions.

-- MCA students with CGPA > 8 in Semester 2 or Semester 4.
SELECT * FROM Students
WHERE Department = 'MCA'
  AND CGPA > 8.0
  AND (Semester = 2 OR Semester = 4);

-- MCA or MBA students with CGPA > 7.5.
SELECT * FROM Students
WHERE (Department = 'MCA' OR Department = 'MBA')
  AND CGPA > 7.5;

-- Completed with score > 70 OR Registered with score > 80.
SELECT * FROM Registrations
WHERE (Status = 'Completed' AND Score > 70)
   OR (Status = 'Registered' AND Score > 80);

-- Not from Kottayam and CGPA > 7.0.
SELECT * FROM Students
WHERE City <> 'Kottayam' AND CGPA > 7.0;

-- CGPA between 7 and 9 and department MCA or MBA.
SELECT * FROM Students
WHERE CGPA BETWEEN 7.0 AND 9.0
  AND Department IN ('MCA', 'MBA');
