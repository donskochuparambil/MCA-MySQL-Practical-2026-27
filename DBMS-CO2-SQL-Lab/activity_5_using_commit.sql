-- Activity 5: Using COMMIT
-- Objective: Save changes permanently using the COMMIT command.

SET autocommit = 0;
START TRANSACTION;

SELECT ProgramID, ProgramName, Fee
FROM TrainingPrograms
WHERE ProgramID = 201;

UPDATE TrainingPrograms
SET Fee = Fee + 500
WHERE ProgramID = 201;

-- Confirm the change before saving.
SELECT ProgramID, ProgramName, Fee
FROM TrainingPrograms
WHERE ProgramID = 201;

COMMIT;

-- Verify that the committed fee remains saved.
SELECT ProgramID, ProgramName, Fee
FROM TrainingPrograms
WHERE ProgramID = 201;

SET autocommit = 1;
