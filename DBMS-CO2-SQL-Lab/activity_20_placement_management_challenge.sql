-- Activity 20: Placement Management Challenge
-- Objective: Apply SQL queries and data manipulation operations to solve the placement scenario.

-- 1. Students belonging to MCA and MBA.
SELECT * FROM Students
WHERE Department IN ('MCA', 'MBA');

-- 2. Students with CGPA above 8.0.
SELECT * FROM Students WHERE CGPA > 8.0;

-- 3. CGPA higher than every student in BCA.
SELECT * FROM Students
WHERE CGPA > ALL (
    SELECT CGPA FROM Students
    WHERE Department = 'BCA' AND CGPA IS NOT NULL
);

-- 4. Students from Kottayam, Idukki and Ernakulam.
SELECT * FROM Students
WHERE City IN ('Kottayam', 'Idukki', 'Ernakulam');

-- 5. Names starting with A and CGPA above 7.0.
SELECT * FROM Students
WHERE StudentName LIKE 'A%' AND CGPA > 7.0;

-- 6. CGPA between 7 and 9, excluding students from Kochi.
SELECT * FROM Students
WHERE CGPA BETWEEN 7.0 AND 9.0
  AND City <> 'Kochi';

-- 7. Students who completed training and scored above 75.
SELECT DISTINCT s.StudentID, s.StudentName, r.Score
FROM Students AS s
JOIN Registrations AS r ON r.StudentID = s.StudentID
WHERE r.Status = 'Completed' AND r.Score > 75;

-- 8. Registrations whose scores have not yet been received.
SELECT * FROM Registrations WHERE Score IS NULL;

-- 9. Training fee after a 10% discount.
SELECT ProgramName, Fee, Fee * 0.90 AS Fee_After_10_Percent_Discount
FROM TrainingPrograms;

-- 10. Insert scholarship-eligible students without duplicates.
INSERT INTO ScholarshipStudents (StudentID, StudentName, Department, CGPA)
SELECT s.StudentID, s.StudentName, s.Department, s.CGPA
FROM Students AS s
WHERE s.CGPA >= 8.0
  AND NOT EXISTS (
      SELECT 1 FROM ScholarshipStudents AS ss
      WHERE ss.StudentID = s.StudentID
  );
SELECT * FROM ScholarshipStudents;

-- 11. Update selected registrations.
UPDATE Registrations
SET Status = 'Completed'
WHERE RegistrationID IN (302, 305)
  AND Status = 'Registered';
SELECT * FROM Registrations WHERE RegistrationID IN (302, 305);

-- 12. Delete cancelled registrations.
SELECT * FROM Registrations WHERE Status = 'Cancelled';
DELETE FROM Registrations WHERE Status = 'Cancelled';
SELECT * FROM Registrations WHERE Status = 'Cancelled';

-- 13. COMMIT demonstration.
SET autocommit = 0;
START TRANSACTION;
UPDATE TrainingPrograms SET Fee = Fee + 100
WHERE ProgramID = 204;
SELECT * FROM TrainingPrograms WHERE ProgramID = 204;
COMMIT;
SELECT * FROM TrainingPrograms WHERE ProgramID = 204;
SET autocommit = 1;

-- 14. ROLLBACK demonstration.
SET autocommit = 0;
START TRANSACTION;
UPDATE TrainingPrograms SET Fee = 99999
WHERE ProgramID = 203;
SELECT * FROM TrainingPrograms WHERE ProgramID = 203;
ROLLBACK;
SELECT * FROM TrainingPrograms WHERE ProgramID = 203;
SET autocommit = 1;
