USE MedicalAppointment;

-- First, we need to declare variables to hold user IDs
-- To keep it in a pure SQL script without stored procedures, we can insert into Users and then Patients using variables or matching subqueries.
-- Let's use user variables to store the IDs of the generated users to associate them correctly in the Patients table.

SET @u1 = UUID_TO_BIN(UUID());
SET @u2 = UUID_TO_BIN(UUID());
SET @u3 = UUID_TO_BIN(UUID());
SET @u4 = UUID_TO_BIN(UUID());
SET @u5 = UUID_TO_BIN(UUID());

INSERT INTO Users (Id, Mobile, PasswordHash, Role, IsActive, CreatedAt, UpdatedAt) VALUES
(@u1, '09121111101', '$2b$12$Hash', 'Patient', TRUE, NOW(), NOW()),
(@u2, '09121111102', '$2b$12$Hash', 'Patient', TRUE, NOW(), NOW()),
(@u3, '09121111103', '$2b$12$Hash', 'Patient', TRUE, NOW(), NOW()),
(@u4, '09121111104', '$2b$12$Hash', 'Patient', TRUE, NOW(), NOW()),
(@u5, '09121111105', '$2b$12$Hash', 'Patient', TRUE, NOW(), NOW());

INSERT INTO Patients (Id, UserId, NationalCode, BirthDate, Gender, CreatedAt, UpdatedAt) VALUES
(UUID_TO_BIN(UUID()), @u1, '0010000001', '1990-01-01', 'Male', NOW(), NOW()),
(UUID_TO_BIN(UUID()), @u2, '0010000002', '1991-02-02', 'Female', NOW(), NOW()),
(UUID_TO_BIN(UUID()), @u3, '0010000003', '1992-03-03', 'Male', NOW(), NOW()),
(UUID_TO_BIN(UUID()), @u4, '0010000004', '1993-04-04', 'Female', NOW(), NOW()),
(UUID_TO_BIN(UUID()), @u5, '0010000005', '1994-05-05', 'Male', NOW(), NOW());


SELECT

COUNT(*) AS Patients

FROM Users

WHERE Role='Patient';
