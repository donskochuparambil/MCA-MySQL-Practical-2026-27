-- Activity 3: Deleting Records
-- Objective: Delete selected registrations and observe foreign key restrictions.

-- 1. Delete one registration by its RegistrationID.
SELECT * FROM Registrations WHERE RegistrationID = 312;
DELETE FROM Registrations WHERE RegistrationID = 312;
SELECT * FROM Registrations WHERE RegistrationID = 312;

-- 2. Delete all registrations with Cancelled status.
SELECT * FROM Registrations WHERE Status = 'Cancelled';
DELETE FROM Registrations WHERE Status = 'Cancelled';
SELECT * FROM Registrations WHERE Status = 'Cancelled';

-- 3. Delete registrations belonging to a selected programme (ProgramID 203).
SELECT * FROM Registrations WHERE ProgramID = 203;
DELETE FROM Registrations WHERE ProgramID = 203;
SELECT * FROM Registrations WHERE ProgramID = 203;

-- 4/5. Referential integrity test:
-- Run the following statement separately after checking that StudentID 101
-- still has registrations. With an ON DELETE RESTRICT/NO ACTION FK it is rejected.
-- If CO1 defined ON DELETE CASCADE or SET NULL, MySQL follows that rule.
-- DELETE FROM Students WHERE StudentID = 101;
