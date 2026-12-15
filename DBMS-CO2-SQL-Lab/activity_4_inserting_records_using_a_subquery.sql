-- Activity 4: Inserting Records Using a Subquery
-- Objective: Insert eligible students into the scholarship table using INSERT INTO ... SELECT.

INSERT INTO ScholarshipStudents (StudentID, StudentName, Department, CGPA)
SELECT s.StudentID, s.StudentName, s.Department, s.CGPA
FROM Students AS s
WHERE s.CGPA >= 8.0
  AND NOT EXISTS (
      SELECT 1
      FROM ScholarshipStudents AS ss
      WHERE ss.StudentID = s.StudentID
  );

SELECT * FROM ScholarshipStudents;

-- Make StudentID 106 eligible in the original Students table.
UPDATE Students
SET CGPA = 8.10
WHERE StudentID = 106;

-- Insert newly eligible students without duplicating existing entries.
INSERT INTO ScholarshipStudents (StudentID, StudentName, Department, CGPA)
SELECT s.StudentID, s.StudentName, s.Department, s.CGPA
FROM Students AS s
WHERE s.CGPA >= 8.0
  AND NOT EXISTS (
      SELECT 1
      FROM ScholarshipStudents AS ss
      WHERE ss.StudentID = s.StudentID
  );

-- Verify the scholarship list.
SELECT * FROM ScholarshipStudents ORDER BY StudentID;
