USE MedicalAppointment;


-- Users

CREATE TABLE IF NOT EXISTS Users
(

    Id BINARY(16) PRIMARY KEY,

    Mobile VARCHAR(20) NOT NULL UNIQUE,

    PasswordHash VARCHAR(255),

    Role VARCHAR(50) NOT NULL,

    IsActive BOOLEAN DEFAULT TRUE,


    CreatedAt TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,

    UpdatedAt TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
        ON UPDATE CURRENT_TIMESTAMP,

    DeletedAt TIMESTAMP NULL,


    INDEX IX_Users_Role(Role),

    INDEX IX_Users_CreatedAt(CreatedAt)

);



-- Patients

CREATE TABLE IF NOT EXISTS Patients
(

    Id BINARY(16) PRIMARY KEY,


    UserId BINARY(16) NOT NULL UNIQUE,


    NationalCode VARCHAR(20) UNIQUE,


    BirthDate DATE,


    Gender VARCHAR(20),


    CreatedAt TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,


    UpdatedAt TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
        ON UPDATE CURRENT_TIMESTAMP,


    DeletedAt TIMESTAMP NULL,


    INDEX IX_Patients_NationalCode(NationalCode),


    CONSTRAINT FK_Patients_Users

    FOREIGN KEY(UserId)

    REFERENCES Users(Id)

);



-- Working Days

CREATE TABLE IF NOT EXISTS WorkingDays
(

    Id BINARY(16) PRIMARY KEY,


    Date DATE NOT NULL UNIQUE,


    IsClosed BOOLEAN DEFAULT FALSE,


    Description VARCHAR(255),


    CreatedAt TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,


    UpdatedAt TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
        ON UPDATE CURRENT_TIMESTAMP,


    DeletedAt TIMESTAMP NULL,


    INDEX IX_WorkingDays_Date(Date)

);



-- Working Shifts

CREATE TABLE IF NOT EXISTS WorkingShifts
(

    Id BINARY(16) PRIMARY KEY,


    WorkingDayId BINARY(16) NOT NULL,


    StartTime TIME NOT NULL,


    EndTime TIME NOT NULL,


    VisitDurationMinutes INT NOT NULL DEFAULT 15,


    CreatedAt TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,


    UpdatedAt TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
        ON UPDATE CURRENT_TIMESTAMP,


    DeletedAt TIMESTAMP NULL,


    INDEX IX_Shifts_WorkingDay(WorkingDayId),



    CONSTRAINT FK_Shifts_WorkingDays

    FOREIGN KEY(WorkingDayId)

    REFERENCES WorkingDays(Id)

);



-- Appointments

CREATE TABLE IF NOT EXISTS Appointments
(

    Id BINARY(16) PRIMARY KEY,


    PatientId BINARY(16) NOT NULL,


    WorkingShiftId BINARY(16) NOT NULL,


    AppointmentDate DATE NOT NULL,


    ArrivalTime TIME NOT NULL,


    Source VARCHAR(20) NOT NULL,


    Status VARCHAR(30) NOT NULL,


    Notes TEXT,


    CreatedAt TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,


    UpdatedAt TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
        ON UPDATE CURRENT_TIMESTAMP,


    DeletedAt TIMESTAMP NULL,



    INDEX IX_Appointments_Patient(PatientId),


    INDEX IX_Appointments_Date(AppointmentDate),


    INDEX IX_Appointments_Status(Status),


    INDEX IX_Appointments_Shift(WorkingShiftId),



    UNIQUE KEY UK_Appointment_Time

    (

        WorkingShiftId,

        AppointmentDate,

        ArrivalTime

    ),



    CONSTRAINT FK_Appointments_Patient

    FOREIGN KEY(PatientId)

    REFERENCES Patients(Id),



    CONSTRAINT FK_Appointments_Shift

    FOREIGN KEY(WorkingShiftId)

    REFERENCES WorkingShifts(Id)

);



-- Payments

CREATE TABLE IF NOT EXISTS Payments
(

    Id BINARY(16) PRIMARY KEY,


    AppointmentId BINARY(16) NOT NULL,


    Amount DECIMAL(18,2) NOT NULL,


    Status VARCHAR(30) NOT NULL,


    TransactionId VARCHAR(100),


    Gateway VARCHAR(50),


    PaidAt TIMESTAMP NULL,


    CreatedAt TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,


    UpdatedAt TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
        ON UPDATE CURRENT_TIMESTAMP,


    DeletedAt TIMESTAMP NULL,



    INDEX IX_Payments_Appointment(AppointmentId),


    INDEX IX_Payments_Status(Status),



    CONSTRAINT FK_Payments_Appointment

    FOREIGN KEY(AppointmentId)

    REFERENCES Appointments(Id)

);
