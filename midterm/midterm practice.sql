USE SQLPractice;
GO


-------------------------------------------------------------------------------

-- Question 3   Explain query processing   2 points
--Why does this query fail? Correct it while keeping the displayed alias.
--State the introductory logical processing order for 
--FROM, WHERE, SELECT, DISTINCT, ORDER BY and TOP.
--SELECT Price * Seats AS TotalValue
--FROM dbo.Courses WHERE TotalValue > 200;


SELECT 
	Price * Seats AS TotalValue
FROM dbo.Courses 
WHERE Price * Seats > 200;


-- CORRECT ORER IS:   FROM - WHERE - SELECT - DISTINCT -ORDER BY- TOP
-- code is select executes after where so where does not know
-- what does totalvalue means

--------------------------------------------------------------------------------

---- Exercise 4   Calculate and classify   3 points
--For every row, return CourseID, Price multiplied by Seats as TotalValue,
--Price reduced by 10 percent and explicitly converted to DECIMAL(10,2) as DiscountPrice,
--and a CASE expression as Availability: None when Seats = 0, 
--Low when Seats is 1 to 5 inclusive, otherwise Available. Sort by CourseID.


SELECT 
	CourseID,
	Price * Seats AS TotalValue,
	CAST(Price * 0.9 AS DECIMAL(10,2)) AS DiscountPrice,
	CASE
		WHEN Seats = 0 THEN 'None'
		WHEN Seats BETWEEN 1 AND 5 THEN 'Low'
		ELSE 'Available'
	END AS Availability
FROM dbo.Courses
ORDER BY CourseID;


-------------------------------------------------------------------------------


---- Exercise 5   Work with dates   3 points
--Use the fixed reference date 2026-10-01. Return CourseID, AddedDate,
--YEAR(AddedDate) as AddedYear, AddedDate plus 30 days as ReviewDate, 
--and DATEDIFF in days from AddedDate to the reference date as DaysSinceAdded.
--Include only rows added in 2026 before September 1, using date comparisons. 
--Sort by AddedDate ascending, then CourseID ascending.
--Do not use GETDATE because the answer should be reproducible.


SELECT 
	CourseID,
	AddedDate,
	YEAR(AddedDate) AS AddedYear,
	DATEADD(DAY, 30, AddedDate) AS ReviewDate,
	DATEDIFF(DAY, AddedDate, '2026-10-01') AS DaysSinceAdded
FROM dbo.Courses
WHERE AddedDate < '2026-09-1' AND AddedDate >= '2026-01-1'
ORDER BY AddedDate ASC, CourseID ASC;


---------------------------------------------------------------------------

---- Exercise 2   Filter and sort   3 points
--Using dbo.Courses, return the two highest-priced rows in IT 
--with Seats between 1 and 12 inclusive and a name that does not contain Mini.
--Display only CourseID, CourseTitle as ItemName, and Price. 
--Sort Price descending, then CourseID ascending to resolve ties


SELECT TOP(2) 
	CourseID,
	CourseTitle AS ItemName,
	Price
FROM dbo.Courses
WHERE Category IN ('IT') 
AND Seats BETWEEN 1 AND 12
AND CourseTitle NOT LIKE '%Mini%'
ORDER BY Price DESC, CourseID ASC;
	
------------------------------------------------------------------------------


---- Exercise 1   Create related tables   3 points
--Write CREATE TABLE statements for dbo.Departments and dbo.NewCourses. 
--The parent needs DepartmentID INT IDENTITY(1,1) PRIMARY KEY and DepartmentName
--NVARCHAR(80) NOT NULL UNIQUE. The child needs CourseID INT IDENTITY(1,1) PRIMARY KEY,
--CourseTitle NVARCHAR(100) NOT NULL, Price DECIMAL(10,2) 
--NOT NULL CHECK (Price >= 0), Seats INT NOT NULL DEFAULT 0 CHECK (Seats >= 0),
--and DepartmentID INT NOT NULL referencing the parent. 
--Then add Notes NVARCHAR(100) NULL to the child with ALTER TABLE.
--Do not change the supplied dbo.Courses.


CREATE TABLE dbo.Departments (
	DepartmentID INT IDENTITY(1,1) 
		CONSTRAINT PK_DEPARTMENT_ID PRIMARY KEY,
	DepartmentName NVARCHAR(80) NOT NULL 
		CONSTRAINT UNIQUE_DEPARTMENT_NAME UNIQUE
);

CREATE TABLE dbo.NewCourses (
	CourseID INT IDENTITY(1,1) 
		CONSTRAINT PK_COURSE_ID PRIMARY KEY,
	CourseTitle NVARCHAR(100) NOT NULL,
	Price DECIMAL(10,2) NOT NULL
		CONSTRAINT CHECK_PRICE CHECK (Price >= 0),
	Seats INT NOT NULL 
		CONSTRAINT DEFAULT_SEATS DEFAULT 0
		CONSTRAINT CHECK_SEATS CHECK (Seats >= 0),
	DepartmentID INT NOT NULL
		CONSTRAINT FK_DEPARTMENT_ID 
			FOREIGN KEY(DepartmentID)
			REFERENCES dbo.Departments(DepartmentID)
);

ALTER TABLE dbo.NewCourses
ADD Notes NVARCHAR(100) NULL;

DROP TABLE dbo.NewCourses;

INSERT INTO dbo.Departments (DepartmentName)
VALUES ('CST'), ('CSB');

SELECT * FROM dbo.Departments;

ALTER TABLE dbo.Departments
ADD LecturerName NVARCHAR(50) NOT NULL
	CONSTRAINT DF_LECT_NAME DEFAULT 'UKNOWN' WITH VALUES;

SELECT * FROM dbo.Departments;


SELECT DB_NAME();