USE MedicalAppointment;



INSERT INTO Payments

(
Id,

AppointmentId,

Amount,

Status,

TransactionId,

Gateway,

PaidAt,

CreatedAt,

UpdatedAt

)


SELECT


UUID_TO_BIN(UUID()),


A.Id,


CASE

WHEN MOD(ROW_NUMBER() OVER(),3)=0 THEN 250000

WHEN MOD(ROW_NUMBER() OVER(),3)=1 THEN 300000

ELSE 350000

END,


CASE

WHEN MOD(ROW_NUMBER() OVER(),8)=0 THEN 'Pending'

WHEN MOD(ROW_NUMBER() OVER(),10)=0 THEN 'Failed'

ELSE 'Paid'

END,


CONCAT(
'TRX-',
ROW_NUMBER() OVER()
),


'ZarinPal',


NOW(),


NOW(),


NOW()


FROM Appointments A;



SELECT

COUNT(*) AS TotalPayments

FROM Payments;
