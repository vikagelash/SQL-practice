
-- ============================================
-- 1. CREATE DATABASE
-- ============================================

IF DB_ID('UniversityDB') IS NULL
    CREATE DATABASE UniversityDB;
GO

USE UniversityDB;
GO


-- ============================================
-- 2. DROP OLD TABLES (IF THEY EXIST)
-- ============================================

DROP TABLE IF EXISTS dbo.Enrollment;
DROP TABLE IF EXISTS dbo.Course;
DROP TABLE IF EXISTS dbo.Student;
DROP TABLE IF EXISTS dbo.Lecturer;
GO


-- ============================================
-- 3. CREATE STUDENT TABLE
-- ============================================

CREATE TABLE dbo.Student (
    student_id INT PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    major VARCHAR(100),
    gpa DECIMAL(3,2)
);
GO


-- ============================================
-- 4. CREATE LECTURER TABLE
-- ============================================

CREATE TABLE dbo.Lecturer (
    lecturer_id INT PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50)
);
GO


-- ============================================
-- 5. CREATE COURSE TABLE
-- ============================================

CREATE TABLE dbo.Course (
    course_id INT PRIMARY KEY,
    course_name VARCHAR(100),
    lecturer_id INT NULL,
    credits INT,

    FOREIGN KEY (lecturer_id)
        REFERENCES dbo.Lecturer(lecturer_id)
);
GO


-- ============================================
-- 6. CREATE ENROLLMENT TABLE
-- ============================================

CREATE TABLE dbo.Enrollment (
    enrollment_id INT PRIMARY KEY,
    student_id INT,
    course_id INT,
    grade DECIMAL(5,2) NULL,
    academic_year INT,
    semester VARCHAR(20),

    FOREIGN KEY (student_id)
        REFERENCES dbo.Student(student_id),

    FOREIGN KEY (course_id)
        REFERENCES dbo.Course(course_id)
);
GO


-- ============================================
-- 7. INSERT STUDENTS
-- ============================================

INSERT INTO dbo.Student
    (student_id, first_name, last_name, major, gpa)
VALUES
    (1, 'Ana', 'Smith', 'Computer Science', 3.80),
    (2, 'Giorgi', 'Brown', 'Computer Science', 3.50),
    (3, 'Nino', 'Davis', 'Business', 3.90),
    (4, 'Luka', 'Wilson', 'Business', 3.20),
    (5, 'Mariam', 'Taylor', 'Mathematics', 3.70),
    (6, 'Data', 'Miller', 'Mathematics', 3.40),
    (7, 'Saba', 'Anderson', 'Computer Science', NULL),
    (8, 'Elene', 'Thomas', NULL, 3.60);
GO


-- ============================================
-- 8. INSERT LECTURERS
-- ============================================

INSERT INTO dbo.Lecturer
    (lecturer_id, first_name, last_name)
VALUES
    (1, 'John', 'Wilson'),
    (2, 'Mary', 'Johnson'),
    (3, 'David', 'Miller'),
    (4, 'Sarah', 'Brown'),
    (5, 'James', 'Taylor');
GO


-- ============================================
-- 9. INSERT COURSES
-- ============================================

INSERT INTO dbo.Course
    (course_id, course_name, lecturer_id, credits)
VALUES
    (1, 'Programming', 1, 6),
    (2, 'Database Systems', 1, 5),
    (3, 'Mathematics', 2, 6),
    (4, 'Academic Writing', 2, 3),
    (5, 'Business Management', 3, 4),
    (6, 'Computer Architecture', 3, 5),
    (7, 'Statistics', NULL, 4);
GO


-- ============================================
-- 10. INSERT ENROLLMENTS
-- ============================================

INSERT INTO dbo.Enrollment
    (enrollment_id, student_id, course_id,
     grade, academic_year, semester)
VALUES
    (1, 1, 1, 95, 2026, 'Fall'),
    (2, 2, 1, 88, 2026, 'Fall'),
    (3, 3, 1, 90, 2026, 'Fall'),
    (4, 1, 2, 85, 2026, 'Fall'),
    (5, 2, 2, 78, 2026, 'Spring'),
    (6, 4, 2, NULL, 2026, 'Fall'),
    (7, 5, 3, 92, 2026, 'Fall'),
    (8, 6, 3, 80, 2026, 'Fall'),
    (9, 3, 5, 89, 2026, 'Fall'),
    (10, 4, 5, 75, 2026, 'Spring'),
    (11, 7, 6, NULL, 2026, 'Fall'),
    (12, 8, 6, 87, 2026, 'Fall'),
    (13, 1, 3, 91, 2025, 'Spring'),
    (14, 5, 1, 84, 2025, 'Spring');
GO


-- ============================================
-- 11. CHECK ALL TABLES
-- ============================================

SELECT * FROM dbo.Student;

SELECT * FROM dbo.Lecturer;

SELECT * FROM dbo.Course;

SELECT * FROM dbo.Enrollment;
GO



-- Task 1  COUNT rows
-- Count every row in dbo.Student.
-- Name the output StudentCount.
-- Explain why COUNT(*) includes Students whose gpa is NULL.


SELECT COUNT(*) AS StudentCount
FROM dbo.Student;


-- Task 2  COUNT and NULL
-- Return AllEnrollments, GradedEnrollments and UngradedEnrollments.
-- Use COUNT(*) and COUNT(grade).
-- Explain why the two counts are different.


SELECT
	COUNT(*) AS ALLEnrollments,
	COUNT(final_grade) AS GradedEnrollments,
	COUNT(*) - COUNT(final_grade) AS UngradedEnrollments
FROM academic.Enrollments;




-- Task 3  SUM and AVG
-- Calculate the total and average of known grades.
-- Give both outputs clear aliases.
-- Explain whether NULL grades behave like zero.

-- Write your query here:


SELECT
	SUM(final_grade) AS Total,
	AVG(final_grade) AS Average
FROM academic.Enrollments;


------------


-- Task 4  MIN and MAX
-- Return the lowest and highest known grade.
-- Also return the earliest and latest academic_year.
-- Explain what each aggregate summarizes.

-- Write your query here:



SELECT
	MIN(final_grade) AS minimum,
	MAX(final_grade) AS MAXIMUM
FROM academic.Enrollments;


--------------------------------------------------------


-- Task 5  GROUP BY one column
-- Count Students in each major.
-- Sort the largest group first.
-- Explain why major must appear in GROUP BY.


SELECT
    major,
	COUNT(*) AS counted_students
FROM 
    dbo.Student
GROUP BY
    major
ORDER BY counted_students DESC;

-------------------------------------------------------

-- Task 6  Several aggregates per group
-- For each course_id, return enrollment count, graded count,
-- average grade, minimum grade and maximum grade.
-- Explain why COUNT(*) and COUNT(grade) may differ.



SELECT 
    course_id,
    COUNT(*) AS conted_enrollment,
    COUNT(grade) AS counted_grade,
    AVG(grade) AS average_grade,
    MIN(grade) AS min_grade,
    MAX(grade) AS max_grade

FROM dbo.Enrollment
GROUP BY
    course_id;
    

-- Task 7  Multiple grouping columns
-- Group Enrollment by academic_year and semester.
-- Return count and average grade for each combination.
-- Explain what one result row represents.

SELECT
    academic_year,
    semester,
    COUNT(*) AS COUNTED_GRADE,
    AVG(grade) AS AVG_GRADE
FROM dbo.Enrollment
GROUP BY
    academic_year,
    semester;


    ------------------------------

-- Task 8  WHERE before grouping
-- For Fall enrollments only, count rows by academic_year.
-- Explain which rows WHERE removes before grouping.


SELECT
    academic_year,
    COUNT(*) AS ROWS_COUNTED
FROM dbo.Enrollment
WHERE semester = 'Fall'
GROUP BY
    academic_year;


-- Task 9  HAVING
-- Return course_id groups that contain at least three enrollments.
-- Explain why this condition belongs in HAVING.


SELECT 
    course_id,
    COUNT(*) AS EnrollmentCount
FROM dbo.Enrollment
GROUP BY
    course_id
HAVING COUNT(*) >= 3;




-- Task 10  WHERE and HAVING
-- Use only Fall 2026 rows.
-- Group by course_id and keep groups with at least two graded rows.
-- Return graded count and average grade.
-- Explain the order in which WHERE and HAVING work.

-- Write your query here:


SELECT
    course_id,
    COUNT(grade) AS GRADEDCOUNT,
    AVG(grade) AS AVGGRADE
FROM  dbo.Enrollment
WHERE 
    semester = 'Fall' 
AND academic_year = 2026
GROUP BY course_id
HAVING COUNT(grade) >= 2;




-- Task 11  Aggregate after INNER JOIN
-- Join Course to Enrollment.
-- Return course_id, course_name, enrollment count and average grade.
-- Explain why both Course columns appear in GROUP BY.

-- Write your query here:


SELECT
    e.course_id,
    c.course_name, 
    COUNT(*) AS ENROLLMENT_COUNT,
    AVG(e.grade) AS AVG_GRADE
FROM dbo.Enrollment AS e
INNER JOIN dbo.Course AS c
    ON e.course_id = c.course_id
GROUP BY
    e.course_id,
    c.course_name;


----


-- Task 12  Aggregate after LEFT JOIN
-- Keep every Course and count matching Enrollment rows.
-- Use COUNT(e.enrollment_id), not COUNT(*).
-- Explain why an unmatched Course must return 0


SELECT
    c.course_id,
    c.course_name,
    COUNT(e.enrollment_id) AS counted_enrollments
FROM dbo.Enrollment AS e
LEFT JOIN dbo.Course AS c
    ON c.course_id = e.course_id
GROUP BY
    c.course_id,
    c.course_name;



-- Task 13  Compare COUNT expressions
-- In one LEFT JOIN query, return COUNT(*) and COUNT(e.enrollment_id)
-- for each Course. Compare the result for Academic Writing.
-- Explain which count answers the business question correctly.



SELECT
    c.course_id,
    c.course_name,
    COUNT(*) AS CountAllRows,
    COUNT(e.enrollment_id) AS ActualEnrollmentCount
FROM dbo.Course AS c
LEFT JOIN dbo.Enrollment AS e
    ON c.course_id = e.course_id
GROUP BY
    c.course_id,
    c.course_name;


 -- Task 14  COUNT DISTINCT
-- Count enrollment rows and distinct Students for each Lecturer.
-- Join Lecturer to Course and Course to Enrollment.
-- Keep Lecturers without courses.
-- Explain why the two counts can differ.


SELECT
    l.lecturer_id,
    COUNT(e.enrollment_id) AS enrollments_count,
    COUNT(DISTINCT e.student_id) AS STUDENTS
FROM dbo.Enrollment AS e
LEFT JOIN dbo.Course AS c
    ON c.course_id = e.course_id
LEFT JOIN dbo.Lecturer AS l
    ON l.lecturer_id = c.lecturer_id
GROUP BY
    l.lecturer_id;


    ----

---- Task 15  NULL group
-- Group Courses by lecturer_id.
-- Return course count and total credits.
-- Use COALESCE and CAST to label NULL as Unassigned.
-- Explain how GROUP BY handles NULL.


SELECT 
    COALESCE(
        CAST(l.lecturer_id AS VARCHAR(20) )
             ,'Unassigned') 
            AS LECTURERID,
    COUNT(*) AS courses,
    SUM(l.credits) AS total_credits
FROM dbo.Course AS l
GROUP BY
    l.lecturer_id;



    ------ Task 16  HAVING with AVG
-- Return majors whose average known GPA is at least 3.40.
-- Include StudentCount and AverageGPA.
-- Explain why AVG(gpa) ignores NULL.


SELECT
    s.major,
    AVG(s.gpa) AS AVG_GPA,
    COUNT(*) AS student_count
FROM dbo.Student AS s
GROUP BY
    s.major
HAVING AVG(s.gpa) >= 3.40;


--- Task 17  Complete report
-- Return every Lecturer with:
-- LecturerName, number of Courses, number of Enrollment rows,
-- number of distinct Students and average known grade.
-- Keep Lecturers who teach no Course.
-- Explain the result grain and every COUNT expression.


SELECT
    l.lecturer_id,
    COUNT(*) AS courses,
    COUNT(e.enrollment_id) AS enrollments,
    COUNT(DISTINCT e.student_id) AS students,
    AVG(e.grade) AS GPA
FROM dbo.Lecturer AS l
LEFT JOIN dbo.Course AS c
    ON l.lecturer_id = c.lecturer_id
LEFT JOIN dbo.Enrollment AS e
    ON e.course_id = c.course_id

GROUP BY
    l.lecturer_id;



-- Task 18  Debugging
-- Correct every error.
-- Intended result: Fall 2026 Courses with at least two enrollments,
-- showing course name, enrollment count and average known grade.

SELECT
    c.course_name,
    COUNT(*) AS EnrollmentCount,
    AVG(e.grade) AS AverageGrade
FROM dbo.Course AS c
INNER JOIN dbo.Enrollment AS e
    ON c.course_id = e.course_id
WHERE 
    e.semester = 'Fall'
AND e.academic_year = 2026
GROUP BY 
    c.course_name,
    c.course_id
HAVING COUNT(*) >= 2;
