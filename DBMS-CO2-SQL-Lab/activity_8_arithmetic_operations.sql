-- Activity 8: Arithmetic Operations
-- Objective: Perform arithmetic calculations in SELECT statements.

-- Fee with an additional administrative charge of 500.
SELECT ProgramName, Fee, Fee + 500 AS Fee_With_Charge
FROM TrainingPrograms;

-- Fee after a 10% increase.
SELECT ProgramName, Fee, Fee * 1.10 AS Fee_After_Increase
FROM TrainingPrograms;

-- Fee after a 15% discount.
SELECT ProgramName, Fee, Fee * 0.85 AS Discounted_Fee
FROM TrainingPrograms;

-- CGPA multiplied by 10 (practice indicator).
SELECT StudentName, CGPA, CGPA * 10 AS CGPA_Indicator
FROM Students;

-- Difference between CGPA and 8.0.
SELECT StudentName, CGPA, CGPA - 8.0 AS Difference_From_8
FROM Students;

-- Registration score with 5 bonus marks.
SELECT RegistrationID, Score, Score + 5 AS Score_With_Bonus
FROM Registrations;

-- Remaining fee after deducting an advance payment of 1000.
SELECT ProgramName, Fee, Fee - 1000 AS Remaining_Fee
FROM TrainingPrograms;
