# Data Dictionary


## Users

| Field | Description |
|-|-|
| Id | شناسه یکتا کاربر |
| Mobile | شماره موبایل |
| PasswordHash | رمز عبور رمزنگاری شده |
| Role | نقش کاربر |
| IsActive | فعال بودن حساب |
| CreatedAt | تاریخ ایجاد |


## Patients

| Field | Description |
|-|-|
| Id | شناسه بیمار |
| UserId | ارتباط با کاربر |
| NationalCode | کد ملی |
| BirthDate | تاریخ تولد |
| Gender | جنسیت |


## WorkingDays

| Field | Description |
|-|-|
| Id | شناسه روز |
| Date | تاریخ کاری |
| IsClosed | تعطیل بودن |
| Description | توضیحات |


## WorkingShifts

| Field | Description |
|-|-|
| Id | شناسه شیفت |
| WorkingDayId | روز کاری |
| StartTime | شروع کار |
| EndTime | پایان کار |
| VisitDurationMinutes | مدت ویزیت |


## Appointments

| Field | Description |
|-|-|
| Id | شناسه نوبت |
| PatientId | بیمار |
| WorkingShiftId | شیفت |
| AppointmentDate | تاریخ مراجعه |
| ArrivalTime | ساعت مراجعه |
| Source | نوع رزرو |
| Status | وضعیت نوبت |


## Payments

| Field | Description |
|-|-|
| Id | شناسه پرداخت |
| AppointmentId | نوبت مربوطه |
| Amount | مبلغ |
| Status | وضعیت پرداخت |
| Gateway | درگاه پرداخت |
