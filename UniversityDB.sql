USE UniversityDB;
GO

---------------------------------------------------------------------------------------

-- Task 1
-- Return every column from dbo.Course. Explain one advantage and one disadvantage of using *.

SELECT * FROM academic.Courses;

-- the advantage of * is that it is fast to write and it returns everything

--------------------------------------------------------------------------------------

-- Task 2
-- Return only student_id, first_name, last_name and major from dbo.Student. Explain why selecting named columns is better for this request.

SELECT student_id, first_name, last_name FROM people.Students;

-- because it gives us the information which we actually need and we can see
-- which culomns we want to query

--------------------------------------------------------------------------------------

-- Task 3
-- Return course_name as CourseName and credits as CreditValue. Explain whether an alias changes the real column name.

SELECT course_name AS CourseName, credits AS CreditValue FROM academic.Courses;

-- no, alies does not change the original table column names

----------------------------------------------------------------------------------

-- Task 4
-- Return each unique department from dbo.Lecturer. Explain why DISTINCT is required.

SELECT DISTINCT department_id FROM people.Instructors;

-- DISTINCT retuns only unique values

-----------------------------------------------------------------------------

-- Task 5
-- Find active students. Return student_id, full name columns and is_active. Explain the comparison condition

-- SELECT student_id, first_name, last_name, is_active  FROM people.Students
-- WHERE is_active = TRUE;

-- WHERE helps us to identify the specific info we need

--------------------------------------------------------------------------------

-- Task 6
 -- Find Computer Science students with GPA at least 3.50. Explain why AND is used.

 SELECT student_id, first_name, last_name, gpa, department_id FROM people.Students
 WHERE gpa >= 3.50 AND department_id = (
      SELECT department_id
      FROM academic.Departments
      WHERE department_name = 'Computer Science' );

-- because we need both conditions at the same time

---------------------------------------------------------------------------------------

-- Task 7
-- Find students who major in Business or enrolled in 2024. Use parentheses and explain the Boolean logic.

SELECT 
    student_id, 
    first_name, 
    last_name, 
    department_id,
    enrollment_date 
FROM people.Students
WHERE YEAR(enrollment_date) = 2024 OR
      department_id = (
      SELECT department_id FROM academic.Departments
      WHERE department_name = 'Business'
      );

------------------------------------------------------------------------------------------

-- Task 8
-- Find students in Computer Science or Economics using IN. Rewrite the same condition with OR, then say which version is clearer.

SELECT 
    *
FROM people.Students
WHERE department_id IN (
    SELECT 
        department_id 
    FROM academic.Departments
    WHERE department_name IN ('Computer Science', 'Economics')
    );

    
SELECT 
    *
FROM people.Students
WHERE department_id IN (
    SELECT 
        department_id 
    FROM academic.Departments
    WHERE department_name = 'Computer Science' OR  department_name = 'Economics'
    );

-- IN is better because it is easier and smaller to write, more convenient

----------------------------------------------------------------------------------------

-- Task 9
-- Find students whose GPA is between 3.00 and 3.70 inclusive. Explain what inclusive means.

SELECT 
    *
FROM people.Students
WHERE gpa BETWEEN 3.00 AND 3.70;

-- inclusive means that 3.00 and 3.70 also counts in

-----------------------------------------------------------------------------------

-- Task 10
-- Find courses whose name begins with Introduction. Explain the position of the % wildcard.

SELECT
    *
FROM academic.Courses
WHERE course_name LIKE 'Introduction%' ;

-- % is at the end/in front of it because the course should begin with the word itroduction

------------------------------------------------------------------------------------------

-- Task 11
-- Find courses whose name contains Fundamentals anywhere. Explain why two % wildcards are used.

SELECT 
    *
FROM academic.Courses
WHERE course_name LIKE '%Fundamentals%';

-- we use % at the end and in the begining because we want any course which contain the word 
-- fundamentals, it does not mean whether it is inthe begining or not

-------------------------------------------------------------------------------------------


--Task 12
-- Find lecturers whose email is missing. Explain why = NULL is incorrect.

SELECT 
 *
FROM people.Instructors
WHERE email IS NULL;


-- we dont write = bacause null is not specific information, it means that we do not have info

--------------------------------------------------------------------------------------------

-- Task 13
-- Find enrollments whose grade is available. Use IS NOT NULL and explain what it removes.

SELECT 
 *
FROM academic.Enrollments
WHERE final_grade IS NOT NULL;

-- it removes the rows which contain NULL value of final_grade

-------------------------------------------------------------------------------

-- Task 14
-- List students with known GPA from highest to lowest. For equal GPAs, sort last_name A to Z. Explain both sort keys.

SELECT *
FROM people.Students 
WHERE gpa IS NOT NULL
ORDER BY gpa DESC, last_name ASC;

--------------------------------------------------------------------------------

-- Task 15
-- Return the five students with the lowest known GPA. Explain why TOP must be combined with ORDER BY.

SELECT TOP (5) *
FROM people.Students 
WHERE gpa IS NOT NULL
ORDER BY gpa ASC;

------------------------------------------------------------------------------------

-- Task 16
-- Return the three courses with the highest credits. Add a second sort key that makes tied results deterministic

SELECT TOP (3) *
FROM academic.Courses
ORDER BY credits DESC, course_name ASC;

------------------------------------------------------------------------------------------

-- Task 17
-- Return the top four active students from Computer Science or Business whose GPA is
-- between 3.00 and 4.00. Show StudentID, FirstName, LastName, Major and GPA using aliases.
-- Sort GPA descending and last name ascending. Explain the purpose of SELECT, FROM,
-- WHERE, IN, BETWEEN, ORDER BY and TOP in your query.


SELECT TOP (4) 
    student_id AS StudentID,
    first_name AS FirstName, 
    last_name AS LastName,
    gpa AS GPA,
    department_id AS Major
FROM people.Students
WHERE department_id IN (
    SELECT department_id 
    FROM academic.Departments 
    WHERE department_name IN ('Computer Science', 'Business')
    )
AND gpa BETWEEN 3.00 AND 4.00 
ORDER BY gpa DESC, last_name ASC ;


----------------------------------------------------------------------------------------

-- Task 18
-- The query below is wrong. Correct every error, run it, and explain each correction. The intended result is the two highest graded Fall 2026 enrollments with a known grade.


-- SELECT grade AS FinalGrade, student_id
-- WHERE semester = Fall AND grade = NULL
-- FROM dbo.Enrollment
-- TOP 2
-- ORDER BY grade;
---------

SELECT  TOP (2)
    final_grade AS FinalGrade,
    student_id
    enrollment_date

FROM academic.Enrollments
WHERE enrollment_date >= '2026-09-01'
  AND enrollment_date < '2026-12-01'
  AND final_grade IS NOT NULL
ORDER BY final_grade DESC;

---------------------------------------------------------------------------------------

