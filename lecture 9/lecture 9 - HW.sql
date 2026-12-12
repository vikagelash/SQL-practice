USE UniversityDB;
GO

/* Run this setup once. It creates practice tables separate from the demonstration. */
DROP TABLE IF EXISTS dbo.L9_PracticeApplication;
DROP TABLE IF EXISTS dbo.L9_PracticeMember;
GO

CREATE TABLE dbo.L9_PracticeMember
(
    MemberID   INT IDENTITY(1,1) PRIMARY KEY,
    FullName   VARCHAR(80) NOT NULL,
    Major      VARCHAR(50) NOT NULL,
    FeePaid    DECIMAL(8,2) NOT NULL CHECK (FeePaid >= 0),
    IsActive   BIT NOT NULL DEFAULT 1
);

CREATE TABLE dbo.L9_PracticeApplication
(
    ApplicationID INT IDENTITY(101,1) PRIMARY KEY,
    ApplicantName VARCHAR(80) NOT NULL,
    Major         VARCHAR(50) NOT NULL,
    Score         INT NOT NULL CHECK (Score BETWEEN 0 AND 100),
    Status        VARCHAR(20) NOT NULL DEFAULT 'Pending'
);

INSERT INTO dbo.L9_PracticeMember (FullName, Major, FeePaid, IsActive)
VALUES ('Nino Beridze','Computer Science',120,1),
       ('Luka Gelashvili','Business',80,1),
       ('Ana Maisuradze','Computer Science',120,1),
       ('Giorgi Kapanadze','Economics',0,0),
       ('Mariam Abashidze','Business',40,1);

INSERT INTO dbo.L9_PracticeApplication (ApplicantName, Major, Score, Status)
VALUES ('Tamar Lomidze','Computer Science',92,'Pending'),
       ('Saba Kiknadze','Business',77,'Pending'),
       ('Elene Khutsishvili','Economics',84,'Pending'),
       ('Dato Chikovani','Computer Science',68,'Pending');
GO


------------------------------------------------------------------------------------------------------

-- /* TASK 1: Write your executable T-SQL below.
-- WHY: Explain why your statement is correct and safe.
*/

-- Your SQL here
GO

-- Insert two new members in one statement. Choose realistic names, majors, fees and active values.
-- Then SELECT the inserted rows. Explain why INSERT VALUES fits this task.


INSERT INTO dbo.L9_PracticeMember (FullName, Major, FeePaid, IsActive)
VALUES
('Vika Gelashvili', 'CS and AI', 0, 1),
('Saba Maisashvili', 'International Relations', 4000, 0);


---------------------------------------------------------------------------------------------------------

-- 2  Local temp table with SELECT INTO
-- Create #HighScoreApplications from applications with Score >= 80. 
-- Keep ApplicationID, ApplicantName, Major and Score.
-- Display the table. Explain what SQL Server creates automatically and what it does not copy.
/* TASK 2: Write your executable T-SQL below.
WHY: Explain why your statement is correct and safe.
*/

-- Your SQL here
GO

SELECT 
    ApplicationID,
    ApplicantName,
    Major,
    Score
INTO #HighScoreApplication
FROM dbo.L9_PracticeApplication
WHERE Score >= 80;

-------------------------------------------------------------------------------------------------------------

-- 3  Explicit local temp table
-- Create #FeeReview with MemberID, FullName, CurrentFee and SuggestedFee. 
-- Choose appropriate data types and constraints.
-- Explain why an explicit CREATE TABLE may be preferable to SELECT INTO.
/* TASK 3: Write your executable T-SQL below.
WHY: Explain why your statement is correct and safe.
*/

-- Your SQL here
GO

CREATE TABLE #FeeReview (
MemberID INT PRIMARY KEY,
FullName VARCHAR(50),
CurrentFee INT,
SuggestedFee INT
);

-----------------------------------------------------------------------------------------------------

-- 4  INSERT...SELECT
--Populate #FeeReview from active members whose FeePaid is below 100.
--Set SuggestedFee to 100. Display the result. Explain how this differs from INSERT VALUES.
/* TASK 4: Write your executable T-SQL below.
WHY: Explain why your statement is correct and safe.
*/

-- Your SQL here
GO

INSERT INTO #FeeReview 
    (MemberID, FullName, CurrentFee, SuggestedFee)
SELECT MemberID, FullName, FeePaid, 100
FROM dbo.L9_PracticeMember
WHERE IsActive = 1
AND FeePaid < 100;


-------------------------------------------------------------------------------------------------------

--5  Global temp table
--Create ##L9_ApprovedCandidates containing applications with Score >= 85. 
--Open a second SSMS query window and verify visibility. Explain the lifetime and risk of a global temp table.
/* TASK 5: Write your executable T-SQL below.
WHY: Explain why your statement is correct and safe.
*/

-- Your SQL here
GO



SELECT  ApplicationID, ApplicantName
INTO ##L9_ApprovedCandidates
FROM dbo.L9_PracticeApplication
WHERE Score >= 85;

--------------------------------------------------------------------------------------------------------------------


-- 6  Safe UPDATE
--Change Pending applications with Score >= 80 to Approved. 
--First write and run a SELECT with the exact same WHERE clause.
--Then UPDATE and verify. Explain what could happen without WHERE.
/* TASK 6: Write your executable T-SQL below.
WHY: Explain why your statement is correct and safe.
*/

-- Your SQL here
GO


SELECT *
FROM dbo.L9_PracticeApplication
WHERE Score >= 80; 

BEGIN TRAN 
    UPDATE dbo.L9_PracticeApplication
    SET Status = 'Approved'
    WHERE Score >= 80
COMMIT TRAN;

--------------------------------------------------------------------------------------------------------------

-- 7  Calculated UPDATE
--Increase FeePaid by 10 percent only for active Business members whose FeePaid is below 100.
--Preview, update and verify. Explain why both conditions belong in WHERE.
/* TASK 7: Write your executable T-SQL below.
WHY: Explain why your statement is correct and safe.
*/

-- Your SQL here
GO

BEGIN TRAN 
    UPDATE dbo.L9_PracticeMember
    SET FeePaid = FeePaid * 1.1
    WHERE FeePaid < 100
    AND Major = 'Business'
    AND IsActive = 1
COMMIT TRAN;

------------------------------------------------------------------------------------------------------------------------

-- 8  Safe DELETE
--Delete only inactive members whose FeePaid is 0. 
--Preview the target rows first. Explain why the preview is part of a safe workflow.
/* TASK 8: Write your executable T-SQL below.
WHY: Explain why your statement is correct and safe.
*/

-- Your SQL here
GO

SELECT * 
FROM dbo.L9_PracticeMember;

DELETE FROM dbo.L9_PracticeMember
WHERE IsActive =  0
AND FeePaid = 0;

-----------------------------------------------------------------------------------------------------------------------

-- 9  DELETE on a disposable copy
-- Create dbo.L9_PracticeApplicationCopy with SELECT INTO. 
--Delete rejected applications from the copy. Explain why DELETE can target selected rows.
/* TASK 9: Write your executable T-SQL below.
WHY: Explain why your statement is correct and safe.
*/

-- Your SQL here
GO


SELECT ApplicationID, ApplicantName, Major, Score, Status
INTO dbo.L9_PracticeApplicationCopy
FROM dbo.L9_PracticeApplication;

SELECT * FROM dbo.L9_PracticeApplicationCopy;

DELETE FROM dbo.L9_PracticeApplicationCopy
WHERE Status = 'Rejected';

----------------------------------------------------------------------------------------

-- 10  TRUNCATE on a disposable copy
--TRUNCATE dbo.L9_PracticeApplicationCopy, then show its row count. 
--Explain three differences between TRUNCATE and DELETE, including WHERE and IDENTITY.
/* TASK 10: Write your executable T-SQL below.
WHY: Explain why your statement is correct and safe.
*/

-- Your SQL here
GO

SELECT * FROM dbo.L9_PracticeApplicationCopy;
TRUNCATE TABLE dbo.L9_PracticeApplicationCopy;
SELECT COUNT(*) FROM dbo.L9_PracticeApplicationCopy;


--------------------------------------------------------------------------------------------


-- 11  ROLLBACK safety test
--Start a transaction, set every member FeePaid to 0 deliberately without WHERE,
--inspect the result, then ROLLBACK. Verify that the original values returned. Explain what ROLLBACK protected.
/* TASK 11: Write your executable T-SQL below.
WHY: Explain why your statement is correct and safe.
*/

-- Your SQL here
GO


BEGIN TRAN
    
    UPDATE dbo.L9_PracticeMember
    SET FeePaid = 0


    SELECT * 
    FROM dbo.L9_PracticeMember

ROLLBACK TRAN;

SELECT * 
FROM dbo.L9_PracticeMember;

-------------------------------------------------------------------------------------------

-- 12  COMMIT a verified change
--Start a transaction and change ApplicationID 102 to Reviewed.
--Inspect that row before committing. COMMIT and verify. Explain when COMMIT should be used.
/* TASK 12: Write your executable T-SQL below.
WHY: Explain why your statement is correct and safe.
*/

-- Your SQL here
GO

SELECT * FROM dbo.L9_PracticeApplication


BEGIN TRAN
    UPDATE dbo.L9_PracticeApplication
    SET Status = 'Approved'
    WHERE ApplicationID = 102

    SELECT * FROM dbo.L9_PracticeApplication

COMMIT TRAN;

SELECT * FROM dbo.L9_PracticeApplication


------------------------------------------------------------------------------------------------

-- 13  One business action, two statements
--Inside one transaction, insert an approved applicant as a new member and update that
--application to Enrolled. Use ApplicationID 101. Commit only after both statements succeed.
--Explain why the statements belong in one transaction.
/* TASK 13: Write your executable T-SQL below.
WHY: Explain why your statement is correct and safe.
*/

-- Your SQL here


BEGIN TRAN 
    
    INSERT INTO dbo.L9_PracticeMember (MemberID, FullName)
    VALUES (101, 'Lika Jojua')

    UPDATE dbo.L9_PracticeApplication
    SET Status = 'Approved'
    WHERE ApplicationID = 101

COMMIT TRAN;