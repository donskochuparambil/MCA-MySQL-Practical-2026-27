-- Activity 6: Using ROLLBACK
-- Objective: Undo an incorrect update using the ROLLBACK command.

SET autocommit = 0;
START TRANSACTION;

SELECT ProgramID, ProgramName, Fee
FROM TrainingPrograms
WHERE ProgramID = 202;

-- Deliberately enter an incorrect fee for practice.
UPDATE TrainingPrograms
SET Fee = 99999
WHERE ProgramID = 202;

SELECT ProgramID, ProgramName, Fee
FROM TrainingPrograms
WHERE ProgramID = 202;

-- Undo the uncommitted incorrect update.
ROLLBACK;

-- Original fee should be restored.
SELECT ProgramID, ProgramName, Fee
FROM TrainingPrograms
WHERE ProgramID = 202;

-- Make a correct update and save it to distinguish COMMIT from ROLLBACK.
START TRANSACTION;
UPDATE TrainingPrograms
SET Fee = Fee + 200
WHERE ProgramID = 202;
COMMIT;

SELECT ProgramID, ProgramName, Fee
FROM TrainingPrograms
WHERE ProgramID = 202;

SET autocommit = 1;
