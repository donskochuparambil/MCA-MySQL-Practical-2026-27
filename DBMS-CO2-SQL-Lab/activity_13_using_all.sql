-- Activity 13: Using ALL
-- Objective: Compare a value with all values returned by a subquery.

-- CGPA greater than every CGPA in the BCA department.
SELECT *
FROM Students
WHERE CGPA > ALL (
    SELECT CGPA
    FROM Students
    WHERE Department = 'BCA' AND CGPA IS NOT NULL
);

-- Score greater than every score in ProgramID 201.
SELECT *
FROM Registrations
WHERE Score > ALL (
    SELECT Score
    FROM Registrations
    WHERE ProgramID = 201 AND Score IS NOT NULL
)
AND Score IS NOT NULL;

-- Fee greater than every fee for programmes conducted by John Mathew.
-- The comparison set should be non-empty; John Mathew conducts programmes here.
SELECT *
FROM TrainingPrograms
WHERE Fee > ALL (
    SELECT Fee
    FROM TrainingPrograms
    WHERE Trainer = 'John Mathew'
);
