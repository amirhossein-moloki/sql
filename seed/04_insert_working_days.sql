USE MedicalAppointment;


INSERT INTO WorkingDays
(
Id,
Date,
IsClosed,
Description,
CreatedAt,
UpdatedAt
)

VALUES

(UUID_TO_BIN(UUID()),'2026-08-01',FALSE,'شنبه',NOW(),NOW()),
(UUID_TO_BIN(UUID()),'2026-08-02',FALSE,'یکشنبه',NOW(),NOW()),
(UUID_TO_BIN(UUID()),'2026-08-03',FALSE,'دوشنبه',NOW(),NOW()),
(UUID_TO_BIN(UUID()),'2026-08-04',FALSE,'سه شنبه',NOW(),NOW()),
(UUID_TO_BIN(UUID()),'2026-08-05',FALSE,'چهارشنبه',NOW(),NOW()),
(UUID_TO_BIN(UUID()),'2026-08-06',FALSE,'پنجشنبه',NOW(),NOW()),
(UUID_TO_BIN(UUID()),'2026-08-07',FALSE,'جمعه',NOW(),NOW()),
(UUID_TO_BIN(UUID()),'2026-08-08',FALSE,'شنبه',NOW(),NOW());


SELECT *

FROM WorkingDays;
