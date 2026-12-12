USE UniversityDB;
GO

------------------------------------------------------------------------
--Task 1  Arithmetic expressions
-- Return course_id, course_name and credits.
-- Calculate EstimatedHours as credits * 25.
-- Calculate WeeklyHours as EstimatedHours / 15.0.

-- Write your query here:

-- WHY IS 15.0 USED INSTEAD OF 15?
GO


SELECT 
	course_id, 
	course_name, 
	credits, 
	credits * 25 AS EstimatedHours,
	(credits * 25) / 15.0 AS WeeklyHours
FROM academic.Courses;


-- because dividing int by int return int and we want precise
-- numbers in decimals


-----------------------------------------------------------------------------

-- Task 2  Precedence
-- Return two calculated values:
-- 100 + 20 * 3
-- (100 + 20) * 3
-- Explain why the results differ.

-- Write your query here:

-- WHY:


SELECT 
	100 + 20 * 3 AS NOPARENTHESES,
	(100 + 20) * 3 AS PARENTHESES;

-- because in second row things written in parentheses executes first,
-- and then multiplication
-- but in first row first happens multipication and then sum


---------------------------------------------------------------------------------

--Task 3  CAST
-- Return enrollment_id, grade and grade converted to INT.
-- Include only rows with a known grade.

-- Write your query here:

-- WHAT HAPPENS TO THE DECIMAL PART AND WHY?
GO


SELECT enrollment_id, final_grade,
	CAST(final_grade AS INT) AS converted_grade
FROM academic.Enrollments
WHERE final_grade IS NOT NULL;

-- ddcimal part is not included as we want whole number int

------------------------------------------------------------------------

-- Task 4  CONVERT
-- Return GETDATE in three forms:
-- original datetime, DATE only, and VARCHAR(10) using style 23.

-- Write your query here:

-- WHY IS STYLE 23 USEFUL?
GO


SELECT
    GETDATE() AS OriginalDateTime,
    CONVERT(DATE, GETDATE()) AS DateOnly,
    CONVERT(VARCHAR(10), GETDATE(), 23) AS FormattedDate;


-- with style 23 we get yyyy-mm-dd type of data


-----------------------------------------------------------------

-- Task 5  CONCAT
-- Return student_id and FullName as first_name + space + last_name.
-- Use CONCAT.

-- Write your query here:

-- HOW DOES CONCAT HANDLE NULL?
GO


SELECT student_id,
	CONCAT(first_name, ' ', last_name) AS FullName
FROM people.Students;


-- null is treated as empty text

---------------------------------------------------------------------------

-- Task 6  LEN LEFT RIGHT
-- Return course_name, its character length,
-- its first 4 characters and its last 5 characters.

-- Write your query here:

-- EXPLAIN EACH FUNCTION:
GO



SELECT course_name,
	LEN(course_name) AS course_name_length,
	LEFT(course_name, 4) AS first_4_character,
	RIGHT(course_name, 5) AS last_5_character
FROM academic.Courses;


-- len returns the length of givven argument
-- left(argument, n) returns the first n character of givven argument
-- right(argument, n) returns the last n character of the argument





-----------------------------------------------------------------------------------

-- Task 7  SUBSTRING
-- Return course_name and 6 characters beginning at position 3.

-- Write your query here:

-- WHY DOES THE START POSITION USE 3 RATHER THAN 2?
GO


SELECT 
	course_name,
	SUBSTRING(course_name, 3, 6)
FROM academic.Courses;

-- because counting positions start from 1 and it is 1,2, 3 rather then 0, 1, 2

-------------------------------------------------------------------------------


-- Task 8  UPPER LOWER TRIM
-- Return each student first_name in original, uppercase and lowercase.
-- Also return TRIM('   database   ') as CleanWord.

-- Write your query here:

-- WHAT DOES TRIM REMOVE?
GO


SELECT 
	first_name,
	UPPER(first_name) AS upper_name,
	LOWER(first_name) AS lower_name,
	TRIM('   database   ') AS CleanWord
FROM people.Students;


-- TRIM removes spaces at the end and at the beggining , not in middle

-------------------------------------------------------------------------------

-- Task 9  REPLACE
-- Return course_name and a version where every space becomes '_'.
-- Do not update the table.

-- Write your query here:

-- WHY DOES THIS QUERY NOT CHANGE STORED DATA?
GO



SELECT 
	course_name,
	REPLACE(course_name, ' ', '_') AS replaced_name
FROM academic.Courses;


-- replace changes current data not stored data
-- REPLACE() only returns a modified version of the string in the query result. 
--It does not update the stored data because the query does not use UPDATE.


-------------------------------------------------------------------------------

-- Task 10  Numeric functions
-- In one SELECT return:
-- ABS(-19.75), ROUND(19.756, 1), CEILING(19.01), FLOOR(19.99),
-- POWER(5, 2), and SQRT(144).

-- Write your query here:

-- EXPLAIN THE DIFFERENCE BETWEEN ROUND, CEILING AND FLOOR:
GO


SELECT 
	ABS(-19.75) AS abs_value,
	ROUND(19.756, 1) AS rounded_value,
	CEILING(19.01) AS ceiling_value,
	FLOOR(19.99) AS floor_value,
	POWER(5, 2) AS powered_value,
	SQRT(144) AS sqrt_value;


-- round round the number for 5+ it adds 1, for 5- it stays same
-- but for ceiling it adds 1 no metter what
-- for floor the whole number is shown

-- ROUND() rounds a number to a specified number of decimal places.
--CEILING() returns the smallest integer greater than or equal to the number, 
--while FLOOR() returns the largest integer less than or equal to the number.


-------------------------------------------------------------------------------


-- Task 11  Date parts
-- Return the current datetime plus separate current year,
-- month and day columns.

-- Write your query here:

-- WHY DO YEAR, MONTH AND DAY RETURN NUMBERS?
GO



SELECT GETDATE() AS current_date_time,
	YEAR(GETDATE()) AS CURRETNT_YEAR,
	MONTH(GETDATE()) AS CURRENT_MONTH,
	DAY(GETDATE()) AS CURRENT_DAY;

-- year, month and day returns whole numbers
-- therefore it returns int numbers

-- YEAR(), MONTH(), and DAY() return integer values because they extract the year,
--month, and day as whole numbers from a date or datetime value.

----------------------------------------------------------------------------------

-- Task 12  DATEADD
-- Return today, 14 days later, 3 months later and 2 years earlier.

-- Write your query here:

-- HOW DO YOU MOVE BACKWARD WITH DATEADD?
GO


SELECT
	DATEADD(DAY, 14, GETDATE()) AS DAY_LATER,
	DATEADD(MONTH, 3, GETDATE()) AS MONTH_LATER,
	DATEADD(YEAR, -2, GETDATE()) AS YEAR_REATLIER;

-- to move backward, we write negatove number


--------------------------------------------------------------------------

-- Task 13  DATEDIFF
-- For students with a birth_date, return first_name, birth_date,
-- approximate age in years and days since birth.

-- Write your query here:

-- WHY MAY DATEDIFF(YEAR, ...) OVERSTATE A COMPLETED AGE?
GO


SELECT 
	first_name,
	birth_date,
	DATEDIFF(YEAR, birth_date, GETDATE()) AS apprx_age,
	DATEDIFF(DAY, birth_date, GETDATE()) AS days_passed
FROM people.Students
WHERE birth_date IS NOT NULL;

-- because datediff caunts boundaries crossed not completed years

--------------------------------------------------------------------------

--Task 14  ISNULL
-- Return student_id, first_name and GPA.
-- Display 0.00 when GPA is NULL using ISNULL.

-- Write your query here:

-- DOES THIS CHANGE THE STORED GPA? EXPLAIN.
GO


SELECT 
	student_id,
	first_name,
	ISNULL(gpa, 0.00) AS GPA
FROM people.Students

-- no, stored data is still null we just display it the other way


-------------------------------------------------------------------------

-- Task 15  COALESCE
-- Return lecturer_id and a ContactValue.
-- ContactValue should use email when present and 'No contact' otherwise.
-- Use COALESCE.

-- Write your query here:

-- WHY CAN COALESCE ACCEPT MORE THAN TWO ARGUMENTS?
GO


SELECT 
	instructor_id,
	COALESCE(email, 'No contact') AS ContactValue
FROM people.Instructors;

-- coalesce can accept more than one value because it checks from
-- left to right and returns the first not null value


----------------------------------------------------------------------------------

-- Task 16  CASE
-- Categorize Course.credits:
-- 6 or more = 'High Credit'
-- 5 = 'Standard Credit'
-- otherwise = 'Low Credit'

-- Return course_name, credits and CreditCategory.

-- Write your query here:

-- WHY DOES WHEN ORDER MATTER?
GO


SELECT 
	course_name,
	credits,
	CASE
		WHEN credits >= 6 THEN 'High Credit'
		WHEN credits = 5 THEN 'Standard credit'
		ELSE 'Low Credit'
	END AS CreditCategory
FROM academic.Courses;

-- WHEN order matters because case returns first true value
-- and if some condition written first is always true
-- then case will not check the second condition

-----------------------------------------------------------------------------

-- Task 17  Combined query
-- Return one row per Student with:
-- StudentID alias
-- FullName in uppercase using CONCAT and UPPER
-- BirthDate as yyyy-mm-dd text, or 'Unknown' when NULL
-- GPA displayed as 0.00 when NULL
-- GPAStatus using CASE: NULL='Not graded', >=3.50='High', else='Standard'
-- Sort by last_name and first_name.

-- Write your query here:

-- EXPLAIN WHY EACH FUNCTION IS USED:
GO


SELECT 
	student_id AS StudentID,
	UPPER(CONCAT(first_name, ' ', last_name)) AS FullName,
	COALESCE(CONVERT(VARCHAR(10), birth_date, 23), 'Unknown') AS BirthDate,
	ISNULL(gpa, 0.00) AS GPA,
	CASE
		WHEN gpa IS NULL THEN 'Not graded'
		WHEN gpa >= 3.50 THEN 'High'
		ELSE 'Standard'
	END AS GPAStatus
FROM people.Students
ORDER BY last_name, first_name;


-------------------------------------------------------------------------------

-- Task 18  Debugging
-- Correct every error in this intended query.
-- Goal: show uppercase full name, current year, and GPA category.

-- INCORRECT QUERY:
-- SELECT
--   CONCAT(first_name last_name) AS FullName,
--   UPPER FullName,
--   YEAR GETDATE() AS CurrentYear,
--   CASE gpa >= 3.5 THEN 'High' ELSE 'Standard' AS Category
-- FROM dbo.Student;

-- Write the corrected query here:

-- EXPLAIN EACH CORRECTION:
GO


SELECT
	UPPER(CONCAT( first_name, ' ', last_name )) AS FullName,
	YEAR(GETDATE()) AS CurrentYear,
	CASE 
		WHEN gpa >= 3.5 THEN 'High' 
		ELSE 'Standard' 
	END AS Category

FROM people.Students;

