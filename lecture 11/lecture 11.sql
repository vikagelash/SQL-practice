
USE UniversityDB;
GO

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
        Booked int NOT NULL CHECK (Booked >= 0),
        DurationMinutes int NOT NULL CHECK (DurationMinutes > 0),
        IsPublished bit NOT NULL,

        CHECK (Booked <= Seats)
    );

    INSERT dbo.L11_PracticeWorkshop
        (WorkshopID, WorkshopTitle, Location, Seats, Booked,
         DurationMinutes, IsPublished)
    VALUES
        (201, 'SQL Clinic',     'Tbilisi', 20, 18, 90, 1),
        (202, 'CV Lab',         'Online',  12, 12, 60, 1),
        (203, 'Python Basics',  'Tbilisi', 16,  9, 120, 1),
        (204, 'Data Posters',   'Batumi',   8,  3, 45, 0),
        (205, 'Interview Lab',  'Online',  15, 10, 90, 1),
        (206, 'Portfolio Lab',  'Batumi',  10,  8, 150, 1);

END;
GO

SELECT
    WorkshopID,
    WorkshopTitle,
    Location,
    Seats,
    Booked,
    DurationMinutes,
    IsPublished
FROM dbo.L11_PracticeWorkshop
ORDER BY WorkshopID;
GO

-- LECTURE 11
---------------------------------------------------------------------------------------------

---- 1. Estimate open seats with local variables
--Declare an integer @WorkshopID and initialize it to 201. 
--Declare a second integer @OpenSeats and use SET to assign the result of Seats
--minus Booked for that ID. Return the ID and the number of open seats. Re-run using ID 202.
--Check: the two runs show 2 and 0 open seats.
--WHY: What does DECLARE do that SET does not? 
--Why must you rerun the declaration along with the test?


DECLARE @WorkshopID INT = 203;
DECLARE @OpenSeats  INT;
SET @OpenSeats = ( SELECT
						Seats - Booked
					FROM dbo.L11_PracticeWorkshop
                    WHERE WorkshopID = @WorkshopID )

SELECT @WorkshopID AS id, @OpenSeats AS open_seats;



--------------------------------------------------------------------------------------

---- 2. Decide whether to open a waiting list
--Use @WorkshopID and @OpenSeats in a batch. 
--If the workshop is full, output the status 'Open waiting list' in one SELECT
--and the workshop title in a second SELECT. Otherwise output 'Registration open' 
--and the number of open seats in a second SELECT. Use BEGIN and END on both branches.
--Use seeded IDs only; test 202 and 203.
--WHY: Why do you need a block around each pair of statements?
--What would change if you used CASE inside a SELECT instead?


IF @OpenSeats = 0 
    BEGIN
        SELECT  'Open waiting list'
        SELECT 
            WorkshopID,
            WorkshopTitle
        FROM dbo.L11_PracticeWorkshop
            WHERE @WorkshopID = WorkshopID
    END
ELSE
    BEGIN
        SELECT 'Registration open';
        SELECT @OpenSeats AS open_seats;
    END



    --------------------------------------------------------------------------------


----- 3. Process a bounded sequence of check-in reminders
--Start at hour 0, and use WHILE to advance one hour at a time,
--with an upper bound of 6. Skip the maintenance hour (3) with CONTINUE. 
--End immediately at hour 5 with BREAK, before printing a reminder. 
--Print the hours where a reminder would be sent; do not actually send anything or write to a table.
--Check: the Messages tab should show reminders for hours 1, 2 and 4 only.
--WHY: Why does moving the counter at the start protect the skip path?
--When would a single SELECT be a better fit than a loop?


DECLARE @hour INT = 0;
WHILE @hour < 6
BEGIN
    SET @hour =  @hour + 1;
    IF @hour = 3 CONTINUE;
    IF @hour = 5 BREAK;
    SELECT @hour;
END
;
--- OUTPUT : 1,2,4

------------------------------------------------------

------- 4. Publish a reusable workshop list
--CREATE VIEW dbo.L11_PracticePublishedWorkshops with WorkshopID, 
--WorkshopTitle, Location and a calculated OpenSeats column for published workshops.
--Query it in WorkshopID order. Then ALTER VIEW so it also exposes 
--DurationMinutes while keeping the same row filter. 
--Query it again and show that the column was added while the same five workshops remain.
--Do not expose unpublished Data Posters.


CREATE VIEW dbo.L11_PracticePublishedWorkshops 
AS
    SELECT 
        WorkshopID,
        WorkshopTitle,
        Location,
        Seats - Booked AS open_seats
    FROM dbo.L11_PracticeWorkshop
    WHERE IsPublished = 1;
GO

ALTER VIEW dbo.L11_PracticePublishedWorkshops 
AS
    SELECT 
        WorkshopID,
        WorkshopTitle,
        Location,
        Seats - Booked AS open_seats,
        DurationMinutes
    FROM dbo.L11_PracticeWorkshop
    WHERE IsPublished = 1;
GO
SELECT * FROM dbo.L11_PracticePublishedWorkshops
ORDER BY WorkshopID;

-----------------------------------------------------------------------------------

-----5. Save a workshop occupancy report as a procedure
--Create dbo.L11_PracticeOccupancyReport with @MinPercent decimal(5,2) 
--and an optional @Location varchar(20) defaulting to NULL. 
--Calculate OccupancyPct as 100.0 times Booked divided by Seats; 
--compare the unrounded value with the threshold.
--Report published workshops meeting the threshold.
--NULL location means all locations. 
--Reject a NULL threshold or a threshold outside 0–100 with a clear message 
--and return before showing rows. 
--Test 80 with no location, 80 with 'Online', and 110.


CREATE OR ALTER PROCEDURE   dbo.L11_PracticeOccupancyReport
    @MiniPercent DECIMAL(5,2),
    @Location varchar(20) IS NULL
AS 
BEGIN 
    OccupancyPct = 100.0 * ( Booked / Seats )
END 