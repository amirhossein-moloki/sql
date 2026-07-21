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
    '09120000002',
    '$2b$12$OperatorHashExample',
    'Operator',
    TRUE,
    NOW(),
    NOW()
);


SELECT

BIN_TO_UUID(Id) AS UserId,
Mobile,
Role

FROM Users

WHERE Role='Operator';
