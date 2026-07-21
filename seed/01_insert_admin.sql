USE MedicalAppointment;


INSERT INTO Users
(
    Id,
    Mobile,
    PasswordHash,
    Role,
    IsActive,
    CreatedAt,
    UpdatedAt
)

VALUES
(
    UUID_TO_BIN(UUID()),
    '09120000001',
    '$2b$12$AdminHashExample',
    'Admin',
    TRUE,
    NOW(),
    NOW()
);


SELECT

BIN_TO_UUID(Id) AS UserId,
Mobile,
Role,
IsActive

FROM Users

WHERE Role='Admin';
