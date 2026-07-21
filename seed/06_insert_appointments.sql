USE MedicalAppointment;


DELIMITER $$


CREATE PROCEDURE GenerateSampleAppointments()

BEGIN

DECLARE i INT DEFAULT 1;

DECLARE PatientUUID BINARY(16);

DECLARE ShiftUUID BINARY(16);

DECLARE AppointmentDateValue DATE;

DECLARE AppointmentTime TIME;

DECLARE patient_count INT;

DECLARE offset_val INT;


-- get total patients count
SELECT COUNT(*) INTO patient_count FROM Patients;


WHILE i <= 60 DO


IF patient_count > 0 THEN
    -- گرفتن بیمار شماره i (using modulo to cycle through available patients if fewer than 60)
    SET offset_val = MOD(i - 1, patient_count);
    SELECT Id
    INTO PatientUUID
    FROM Patients
    ORDER BY CreatedAt
    LIMIT offset_val, 1;
ELSE
    SET PatientUUID = NULL;
END IF;


-- گرفتن یک شیفت
SELECT Id
INTO ShiftUUID
FROM WorkingShifts
ORDER BY CreatedAt
LIMIT 0, 1;



-- پخش تاریخ بین ۸ روز
SET offset_val = MOD(i - 1, 8);
SELECT Date
INTO AppointmentDateValue
FROM WorkingDays
ORDER BY Date
LIMIT offset_val, 1;



-- ساخت ساعت‌های ۱۵ دقیقه‌ای
SET AppointmentTime =

ADDTIME(

'16:00:00',

SEC_TO_TIME((i-1)*900)

);


IF PatientUUID IS NOT NULL AND ShiftUUID IS NOT NULL THEN

    INSERT INTO Appointments

    (
    Id,
    PatientId,
    WorkingShiftId,
    AppointmentDate,
    ArrivalTime,
    Source,
    Status,
    Notes,
    CreatedAt,
    UpdatedAt
    )

    VALUES

    (
    UUID_TO_BIN(UUID()),

    PatientUUID,

    ShiftUUID,

    AppointmentDateValue,

    AppointmentTime,


    CASE

    WHEN i <= 5 THEN 'Phone'

    WHEN i <= 10 THEN 'InPerson'

    ELSE 'Online'

    END,


    CASE

    WHEN MOD(i,10)=0 THEN 'Cancelled'

    WHEN MOD(i,7)=0 THEN 'NoShow'

    WHEN MOD(i,5)=0 THEN 'Completed'

    ELSE 'Reserved'

    END,


    CONCAT(
    'ویزیت آزمایشی شماره ',
    i
    ),

    NOW(),

    NOW()

    );

END IF;


SET i=i+1;


END WHILE;


END $$


DELIMITER ;



CALL GenerateSampleAppointments();



DROP PROCEDURE GenerateSampleAppointments;



SELECT

COUNT(*) AS TotalAppointments

FROM Appointments;
