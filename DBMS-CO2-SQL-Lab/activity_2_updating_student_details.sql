-- Activity 2: Updating Student Details
-- Objective: Change student details, programme fees, and registration information.

UPDATE Students
SET City = 'Kochi'
WHERE StudentID = 101;

UPDATE Students
SET CGPA = 8.90
WHERE StudentID = 102;

UPDATE TrainingPrograms
SET Fee = Fee * 1.10
WHERE ProgramID = 201;

UPDATE Registrations
SET Status = 'Completed'
WHERE RegistrationID = 302 AND Status = 'Registered';

-- Set scores for registrations in ProgramID 202.
UPDATE Registrations
SET Score = 80
WHERE ProgramID = 202;

-- Change all registrations for ProgramID 204 to Registered.
UPDATE Registrations
SET Status = 'Registered'
WHERE ProgramID = 204;

-- Verify changes.
SELECT * FROM Students WHERE StudentID IN (101, 102);
SELECT * FROM TrainingPrograms WHERE ProgramID = 201;
SELECT * FROM Registrations WHERE ProgramID IN (202, 204);
