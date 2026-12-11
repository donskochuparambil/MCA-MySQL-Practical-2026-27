
/*
Course   : MySQL Practical
Topic    : CREATE INDEX, DROP INDEX and TRUNCATE
Database : citycare_db
Date     : 11-12-2026
Author   : Your Name
*/


-- Select existing database
USE citycare_db;


-- 1. CREATE INDEX

CREATE INDEX idx_doctor_specialization
ON doctor(specialization);

-- Verify created index
SHOW INDEX FROM doctor;


-- 2. DROP INDEX

DROP INDEX idx_doctor_specialization ON doctor;

-- Verify index removal
SHOW INDEX FROM doctor;


-- 3. TRUNCATE TABLE

-- Check records before truncation
SELECT * FROM appointment;

-- Delete all records but retain table structure
TRUNCATE TABLE appointment;

-- Verify truncation
SELECT * FROM appointment;

-- Verify table structure
DESCRIBE appointment;



