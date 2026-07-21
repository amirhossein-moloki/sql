USE MedicalAppointment;


INSERT INTO WorkingShifts
(
Id,
WorkingDayId,
StartTime,
EndTime,
VisitDurationMinutes,
CreatedAt,
UpdatedAt
)

SELECT

UUID_TO_BIN(UUID()),

Id,

'16:00:00',

'23:00:00',

15,

NOW(),

NOW()

FROM WorkingDays;


SELECT

COUNT(*) AS TotalShifts

FROM WorkingShifts;
