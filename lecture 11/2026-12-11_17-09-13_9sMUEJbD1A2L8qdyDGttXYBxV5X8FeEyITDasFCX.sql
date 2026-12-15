/*
LECTURE 11 | INDIVIDUAL WORK SETUP | SQL SERVER / SSMS
Workshop registration dataset. Run once in your own UniversityDB.
If the table exists, this script leaves it and its rows unchanged.
Student views, procedures and functions are not created here.
*/
USE UniversityDB;
GO
IF OBJECT_ID(N'dbo.L11_PracticeWorkshop', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.L11_PracticeWorkshop
    (
        WorkshopID int NOT NULL PRIMARY KEY,
        WorkshopTitle varchar(60) NOT NULL,
        Location varchar(20) NOT NULL,
        Seats int NOT NULL CHECK (Seats > 0),
        Booked int NOT NULL CHECK (Booked >= 0 AND Booked <= Seats),
        DurationMinutes int NOT NULL CHECK (DurationMinutes > 0),
        IsPublished bit NOT NULL
    );

    INSERT dbo.L11_PracticeWorkshop
        (WorkshopID, WorkshopTitle, Location, Seats, Booked,
         DurationMinutes, IsPublished)
    VALUES
        (201, 'SQL Clinic',     'Tbilisi',  20, 18,  90, 1),
        (202, 'CV Lab',         'Online',   12, 12,  60, 1),
        (203, 'Python Basics', 'Tbilisi',  16,  9, 120, 1),
        (204, 'Data Posters',  'Batumi',    8,  3,  45, 0),
        (205, 'Interview Lab', 'Online',   15, 10,  90, 1),
        (206, 'Portfolio Lab', 'Batumi',   10,  8, 150, 1);
END;
GO
SELECT WorkshopID, WorkshopTitle, Location, Seats, Booked,
       DurationMinutes, IsPublished
FROM dbo.L11_PracticeWorkshop
ORDER BY WorkshopID;
GO
