CREATE DATABASE PROJECT;
USE PROJECT;
GO

CREATE TABLE dbo.Departments (
	DepartmentID INT IDENTITY(1,1)
		CONSTRAINT PK_DEPRTMENT_ID PRIMARY KEY,
	DepartmentName NVARCHAR(100) NOT NULL
		CONSTRAINT UNIQUE_DEPARTMENT_NAME UNIQUE,
	OfficeLocation NVARCHAR(100),
	Budget DECIMAL(12,2)
		CONSTRAINT DEFAULT_BUDGET DEFAULT 0
);

CREATE TABLE dbo.Students (
	StudentID INT IDENTITY(1,1)
		CONSTRAINT PK_STUDENT_ID PRIMARY KEY,
	first_name NVARCHAR(50) NOT NULL,
	last_name NVARCHAR(50) NOT NULL,
	email NVARCHAR(150) NOT NULL
		CONSTRAINT UNIQUE_STUDENT_EMAIL UNIQUE,
	age INT 
		CONSTRAINT CHECK_STUDENT_AGE CHECK (age BETWEEN 16 AND 100),
	city NVARCHAR(50),
	registration_date DATE
		CONSTRAINT DEFAULT_REGISTRATION_DATE DEFAULT GETDATE()
);

CREATE TABLE dbo.Courses (
	CourseID INT IDENTITY(1,1)
		CONSTRAINT PK_COURSE_ID PRIMARY KEY,
	course_name NVARCHAR(100) NOT NULL,
	price DECIMAL(8,2)
		CONSTRAINT CHECK_PRICE CHECK (price >=0),
	credits INT 
		CONSTRAINT CHECK_CREDITS CHECK (credits BETWEEN 1 AND 10),
	description NVARCHAR(300),
	DepartmentID INT NOT NULL
		CONSTRAINT FK_DEPARTMENT_ID FOREIGN KEY (DepartmentID)
		REFERENCES dbo.Departments(DepartmentID)

);

CREATE TABLE dbo.Enrollments (
	EnrollmentID INT IDENTITY(1,1)
		CONSTRAINT PK_ENROLLMENT_ID PRIMARY KEY,
	enrollment_date DATE
		CONSTRAINT DEFAULT_DATE DEFAULT GETDATE(),
	grade INT
		CONSTRAINT CHECK_GRADE CHECK (grade BETWEEN 0 AND 100),
	status NVARCHAR(50) 
		CONSTRAINT DEFAULT_STATUS DEFAULT 'Active',

	StudentID INT NOT NULL
		CONSTRAINT FK_STUDENT_ID FOREIGN KEY(StudentID)
		REFERENCES dbo.Students(StudentID),
	CourseID INT NOT NULL
		CONSTRAINT FK_COURSE_ID FOREIGN KEY(CourseID)
		REFERENCES dbo.Courses(CourseID)
);


INSERT INTO dbo.Departments (DepartmentName, OfficeLocation, Budget)
VALUES 
	('CST', 'A2', 1400), 
	('CSB', 'A3', 800),  
	('CSA', 'A5', 700),
	('CSG', 'A1', 1200);


INSERT INTO dbo.Students 
	(first_name, last_name, email, age, city)
VALUES 
	('Vika', 'Gelashvili', 'v.gelashvili@edu.ge', 18, 'Tbilisi'),
	('Beqa', 'Gelashvili', 'b.gelashvili@edu.ge', 20, 'Tbilisi'),
	('Lika', 'JoJua', 'l.jojua@edu.ge', 19, 'Batumi'),
	('Nika', 'Axalaia', 'n.axalaia@edu.ge', 18, 'Qutaisi');



INSERT INTO dbo.Courses
    (course_name, price, credits, description, DepartmentID)
VALUES
    ('SQL Basics', 200, 4, 'Introduction to SQL', 1),
    ('Python Programming', 250, 5, 'Learn Python programming', 1),
    ('Web Development', 300, 5, 'HTML, CSS and JavaScript', 1),
    ('Accounting', 180, 3, 'Introduction to accounting', 2),
    ('Marketing', 220, 4, 'Marketing fundamentals', 2),
    ('Calculus', 150, 5, 'Introduction to calculus', 3),
    ('Computer Architecture', 280, 5, 'Computer hardware and architecture', 4),
    ('Data Science', 350, 6, 'Introduction to data science', 1);


INSERT INTO dbo.Enrollments
    (StudentID, CourseID, enrollment_date, grade)
VALUES
    (1, 1, '2026-09-10', 95),
    (1, 2, '2026-09-12', 88),
    (1, 8, '2026-09-15', NULL),
    (2, 1, '2026-09-11', 82),
    (2, 4, '2026-09-16', 91),
    (2, 5, '2026-09-18', NULL),
    (3, 2, '2026-09-13', 76),
    (3, 3, '2026-09-17', NULL),
    (4, 6, '2026-09-14', 89),
    (4, 7, '2026-09-19', NULL);

SELECT * FROM dbo.Courses;

SELECT * FROM dbo.Enrollments;

ALTER TABLE dbo.Enrollments
ADD CONSTRAINT UQ_STUDENT_COURSE UNIQUE (StudentID, CourseID);

SELECT first_name, last_name, email
FROM dbo.Students;

SELECT	
	first_name AS FIRSTNAME,
	last_name AS LASTNAME
FROM dbo.Students;


SELECT DISTINCT city
FROM dbo.Students;

SELECT TOP(5) *,
	course_name AS CourseTitle,
	price AS OriginalPrice,
	credits AS CreditHour
FROM dbo.Courses
WHERE 
	DepartmentID in (1,2,3)
	AND price BETWEEN 150 AND 350
	AND course_name NOT LIKE '%Accounting%'
	AND (course_name LIKE '%a%' OR price > 300)
	AND credits IS NOT NULL
ORDER BY price DESC,CourseID ASC;
	


SELECT 
	UPPER(CONCAT(first_name, ' ', last_name)) AS FULLNAME
FROM dbo.Students;

SELECT 
	course_name,
	LEN(course_name) AS length_0f_name,
	LEFT(course_name, 3) AS first_three,
	RIGHT(course_name, 3) AS last_three,
	SUBSTRING(course_name, 2, 4) AS substring_of_name,
	REPLACE(course_name, 'Programming', 'Development') AS new_name,
	TRIM(course_name) AS trimmed_name,
	price,
	price * 0.90 AS discounted_price,
	price + 50 AS pluss_50,
	price / 2,
	price % 7,
	CAST(price AS INT),
	CAST(price AS VARCHAR(20))
FROM dbo.Courses;


SELECT 
	ABS(-125),
	SQRT(144),
	ROUND(157.892, 1),
	CEILING(157.892),
	FLOOR(157.892),
	POWER(5, 3);


SELECT
 GETDATE() AS current_date_time,
 registration_date,
 YEAR(registration_date),
 MONTH(registration_date),
 DAY(registration_date),
 DATEADD(DAY, 30, registration_date),
 DATEADD(DAY, 90, registration_date),
 DATEDIFF(MONTH, registration_date, GETDATE()),
 DATEDIFF(DAY, registration_date, GETDATE())

FROM dbo.Students;



SELECT 
	COALESCE(grade,  0)
FROM dbo.Enrollments;



SELECT
	COALESCE(city, 'Unknown') AS info
FROM dbo.Students;


SELECT
	CASE
		WHEN grade = 0 THEN 'Not graded'
		WHEN grade >= 90 THEN 'GOOD'
	ELSE 'OKAY'
	END AS grading

FROM dbo.Enrollments;