-- Activity 1: Inserting Records
-- Objective: Insert sample student, training programme, and registration records.

INSERT INTO Students
(StudentID, StudentName, Gender, Department, Semester, CGPA, City)
VALUES
(101, 'Ananya Nair', 'Female', 'MCA', 2, 8.70, 'Kottayam'),
(102, 'Arjun Kumar', 'Male', 'MCA', 4, 8.20, 'Idukki'),
(103, 'Meera Thomas', 'Female', 'MBA', 2, 9.10, 'Ernakulam'),
(104, 'Rahul Das', 'Male', 'BCA', 4, 7.40, 'Kottayam'),
(105, 'Akhil Raj', 'Male', 'BCA', 3, 6.80, 'Idukki'),
(106, 'Anu Maria', 'Female', 'MCA', 3, 7.90, 'Alappuzha'),
(107, 'Nikhil S', 'Male', 'MBA', 4, 8.50, 'Thrissur'),
(108, 'Sara Joseph', 'Female', 'BCA', 2, 5.90, NULL),
(109, 'Kiran Mohan', 'Male', 'MCA', 4, 8.00, 'Kottayam'),
(110, 'Amina Fathima', 'Female', 'MBA', 3, 7.20, 'Idukki');

INSERT INTO TrainingPrograms
(ProgramID, ProgramName, Trainer, Fee, Duration)
VALUES
(201, 'Java Programming', 'John Mathew', 6000.00, '8 Weeks'),
(202, 'Python Development', 'Priya Menon', 7500.00, '10 Weeks'),
(203, 'Data Analytics', 'John Mathew', 5000.00, '6 Weeks'),
(204, 'Web Development', 'Asha Roy', 3500.00, '8 Weeks');

INSERT INTO Registrations
(RegistrationID, StudentID, ProgramID, RegistrationDate, Status, Score)
VALUES
(301, 101, 201, '2026-11-01', 'Completed', 88),
(302, 102, 202, '2026-11-02', 'Registered', NULL),
(303, 103, 203, '2026-11-03', 'Completed', 92),
(304, 104, 201, '2026-11-04', 'Cancelled', 45),
(305, 105, 204, '2026-11-05', 'Registered', NULL),
(306, 106, 202, '2026-11-06', 'Completed', 76),
(307, 107, 203, '2026-11-07', 'Completed', 81),
(308, 108, 204, '2026-11-08', 'Cancelled', NULL),
(309, 109, 201, '2026-11-09', 'Registered', 67),
(310, 110, 202, '2026-11-10', 'Completed', 73),
(311, 101, 203, '2026-11-11', 'Registered', NULL),
(312, 103, 204, '2026-11-12', 'Completed', 85);

-- Verify inserted records.
SELECT * FROM Students;
SELECT * FROM TrainingPrograms;
SELECT * FROM Registrations;
