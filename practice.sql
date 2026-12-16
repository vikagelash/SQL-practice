USE UniversityDB;
GO

-- Student name:
-- Group:
-- Date:


-- Task 1  COUNT rows
-- Count every row in dbo.Student.
-- Name the output StudentCount.
-- Explain why COUNT(*) includes Students whose gpa is NULL.

-- Write your query here:


SELECT COUNT(*) AS counted_rows FROM dbo.Student;



-- Task 2  COUNT and NULL
-- Return AllEnrollments, GradedEnrollments and UngradedEnrollments.
-- Use COUNT(*) and COUNT(grade).
-- Explain why the two counts are different.

-- Write your query here:


SELECT 
COUNT(*) AS AllEnrollments,
COUNT(grade) AS GradedEnrollments,
COUNT(*) - COUNT(grade) AS UngradedEnrollments
FROM dbo.Enrollment;


-- Task 3  SUM and AVG
-- Calculate the total and average of known grades.
-- Give both outputs clear aliases.
-- Explain whether NULL grades behave like zero.

-- Write your query here:


SELECT 
	SUM(grade) AS total,
	AVG(grade) AS average
FROM dbo.Enrollment;



-- Task 4  MIN and MAX
-- Return the lowest and highest known grade.
-- Also return the earliest and latest academic_year.
-- Explain what each aggregate summarizes.

-- Write your query here:

SELECT * FROM dbo.Enrollment;

SELECT 
	MIN(grade) AS min_grade,
	MAX(grade) AS max_grade,
	MIN(academic_year) AS earliest_year,
	MAX(academic_year) AS latest_year
FROM dbo.Enrollment;



-- Task 5  GROUP BY one column
-- Count Students in each major.
-- Sort the largest group first.
-- Explain why major must appear in GROUP BY.

-- Write your query here:


SELECT 
	major,
	COUNT(*) AS students_in_major
FROM dbo.Student 
GROUP BY major
ORDER BY students_in_major DESC ;



-- Task 6  Several aggregates per group
-- For each course_id, return enrollment count, graded count,
-- average grade, minimum grade and maximum grade.
-- Explain why COUNT(*) and COUNT(grade) may differ.

-- Write your query here:

SELECT
	course_id,
	COUNT(*) AS enrollment_count,
	COUNT(grade) AS grade_count,
	AVG(grade) AS average,
	MIN(grade) AS minimum,
	MAX(grade) AS maximum
FROM dbo.Enrollment
GROUP BY course_id;



-- Task 7  Multiple grouping columns
-- Group Enrollment by academic_year and semester.
-- Return count and average grade for each combination.
-- Explain what one result row represents.

-- Write your query here:



SELECT
	academic_year,
	semester,
	COUNT(*) AS enrollment_count,
	AVG(grade) AS average

FROM dbo.Enrollment
GROUP BY academic_year, semester;



-- Task 8  WHERE before grouping
-- For Fall enrollments only, count rows by academic_year.
-- Explain which rows WHERE removes before grouping.

-- Write your query here:



SELECT
	academic_year,
	COUNT(*) AS enrollments
FROM dbo.Enrollment
WHERE semester = 'Fall'
GROUP BY academic_year;


-- Task 9  HAVING
-- Return course_id groups that contain at least three enrollments.
-- Explain why this condition belongs in HAVING.

-- Write your query here:


SELECT 
	course_id,
	COUNT(*) AS enrollment_count
FROM dbo.Enrollment
GROUP BY course_id
HAVING COUNT(*) >= 3;




-- Task 10  WHERE and HAVING
-- Use only Fall 2026 rows.
-- Group by course_id and keep groups with at least two graded rows.
-- Return graded count and average grade.
-- Explain the order in which WHERE and HAVING work.

-- Write your query here:


SELECT 
	course_id,
	COUNT(grade) AS grades_counted,
	AVG(grade) AS average

FROM dbo.Enrollment
WHERE semester = 'Fall' 
AND academic_year =  2026
GROUP BY course_id
HAVING COUNT(grade) >= 2;



-- Task 11  Aggregate after INNER JOIN
-- Join Course to Enrollment.
-- Return course_id, course_name, enrollment count and average grade.
-- Explain why both Course columns appear in GROUP BY.

-- Write your query here:



SELECT 
	c.course_id,
	c.course_name,
	COUNT(*) AS enrollment_count,
	AVG(e.grade) AS average
FROM dbo.Enrollment AS e
INNER JOIN dbo.Course AS c
	ON c.course_id = e.course_id
GROUP BY c.course_id, course_name;




---- Task 12  Aggregate after LEFT JOIN
-- Keep every Course and count matching Enrollment rows.
-- Use COUNT(e.enrollment_id), not COUNT(*).
-- Explain why an unmatched Course must return 0.

-- Write your query here:


SELECT 
	c.course_id,
	c.course_name,
	COUNT(e.enrollment_id) AS enrollments

FROM dbo.Enrollment AS e
LEFT JOIN dbo.Course AS c
	ON e.course_id = c.course_id
GROUP BY c.course_id, c.course_name;



-- Task 13  Compare COUNT expressions
-- In one LEFT JOIN query, return COUNT(*) and COUNT(e.enrollment_id)
-- for each Course. Compare the result for Academic Writing.
-- Explain which count answers the business question correctly.

-- Write your query here:


SELECT 
	c.course_id,
	c.course_name,
	COUNT(e.enrollment_id) AS real_enrollments,
	COUNT(*) AS all_enrollment
FROM dbo.Enrollment AS e
LEFT JOIN dbo.Course AS c
	ON c.course_id = e.course_id
GROUP BY c.course_id, c.course_name
;


--- Task 14  COUNT DISTINCT
-- Count enrollment rows and distinct Students for each Lecturer.
-- Join Lecturer to Course and Course to Enrollment.
-- Keep Lecturers without courses.
-- Explain why the two counts can differ.

-- Write your query here:


SELECT
	l.lecturer_id,
	COUNT(DISTINCT e.student_id) AS all_enrollments,
	COUNT(e.enrollment_id) AS students
FROM dbo.Enrollment AS e
LEFT JOIN dbo.Course AS c
ON c.course_id = e.course_id
LEFT JOIN dbo.Lecturer AS l
ON l.lecturer_id = c.lecturer_id
GROUP BY l.lecturer_id;


-- Task 15  NULL group
-- Group Courses by lecturer_id.
-- Return course count and total credits.
-- Use COALESCE and CAST to label NULL as Unassigned.
-- Explain how GROUP BY handles NULL.

-- Write your query here:



SELECT 
	COALESCE(CAST(c.lecturer_id AS VARCHAR(10)), 'Unassigned') AS lecturer_id,
	COUNT(c.course_id) AS total_courses,
	SUM(c.credits) AS total_credits
FROM dbo.Course AS c
GROUP BY c.lecturer_id;




-- Task 16  HAVING with AVG
-- Return majors whose average known GPA is at least 3.40.
-- Include StudentCount and AverageGPA.
-- Explain why AVG(gpa) ignores NULL.

-- Write your query here:


SELECT 
	CONCAT(s.major, 'Unassigned'),
	AVG(s.gpa) AS average_gpa,
	COUNT(*) AS students_counted

FROM dbo.Student AS s
GROUP BY s.major
HAVING AVG(s.gpa) >= 3.40;



-- Task 17  Complete report
-- Return every Lecturer with:
-- LecturerName, number of Courses, number of Enrollment rows,
-- number of distinct Students and average known grade.
-- Keep Lecturers who teach no Course.
-- Explain the result grain and every COUNT expression.

-- Write your query here:



SELECT
	l.lecturer_id,
	CONCAT(l.first_name, ' ', l.last_name) AS LecturerName,
	COUNT(DISTINCT c.course_id) AS Courses_thet_teach,
	COUNT(e.enrollment_id) AS enrollments,
	COUNT(DISTINCT e.student_id) AS distinct_students,
	COALESCE( 
		
	CAST( AVG(e.grade) AS VARCHAR(20) ) , 'UNKNOWN'
	
	) AS average
FROM dbo.Course AS c
RIGHT JOIN dbo.Lecturer AS l
	ON c.lecturer_id = l.lecturer_id
LEFT JOIN dbo.Enrollment AS e
	ON e.course_id = c.course_id
GROUP BY 
	l.lecturer_id, 
	l.first_name, 
	l.last_name;


-- Task 18  Debugging
-- Correct every error.
-- Intended result: Fall 2026 Courses with at least two enrollments,
-- showing course name, enrollment count and average known grade.

SELECT
    c.course_name,
    COUNT(*) AS EnrollmentCount,
    AVG(e.grade) AS AverageGrade
FROM dbo.Course AS c
LEFT JOIN dbo.Enrollment AS e
    ON c.course_id = e.course_id
WHERE
	e.semester = 'Fall'
AND
	e.academic_year = 2026
GROUP BY 
	c.course_id,
	c.course_name
HAVING COUNT(*) >= 2;

-- Write the corrected query here:
-- Explain every correction with SQL comments.




--------------------------------------------------------------------------------------------------------------


-- SQL LECTURE 6: JOINS

/*
    Lecture 6 - UniversityDB setup
    Caucasus University

    Run this complete file once in Microsoft SQL Server Management Studio.

    IMPORTANT:
    If UniversityDB already contains the four tables used in this course,
    this script removes and recreates them so every student has identical data.

    Tables:
      dbo.Student
      dbo.Lecturer
      dbo.Course
      dbo.Enrollment
*/

USE master;
GO

/* Create the database only when it does not already exist. */
IF DB_ID(N'UniversityDB') IS NULL
BEGIN
    EXEC(N'CREATE DATABASE UniversityDB;');
END;
GO

USE UniversityDB;
GO

/* Remove child tables before parent tables because of foreign keys. */
DROP TABLE IF EXISTS dbo.Enrollment;
DROP TABLE IF EXISTS dbo.Course;
DROP TABLE IF EXISTS dbo.Lecturer;
DROP TABLE IF EXISTS dbo.Student;
GO

/* ============================================================
   1. STUDENT
   One row represents one student.
   ============================================================ */
CREATE TABLE dbo.Student
(
    student_id       INT           NOT NULL,
    first_name       VARCHAR(50)   NOT NULL,
    last_name        VARCHAR(50)   NOT NULL,
    birth_date       DATE          NULL,
    major            VARCHAR(100)  NOT NULL,
    gpa              DECIMAL(3,2)  NULL,
    enrollment_year  INT           NOT NULL,
    is_active        BIT           NOT NULL DEFAULT(1),

    CONSTRAINT PK_Student
        PRIMARY KEY (student_id),

    CONSTRAINT CK_Student_GPA
        CHECK (gpa IS NULL OR gpa BETWEEN 0.00 AND 4.00),

    CONSTRAINT CK_Student_EnrollmentYear
        CHECK (enrollment_year BETWEEN 2020 AND 2100)
);
GO

/* ============================================================
   2. LECTURER
   One row represents one lecturer.
   ============================================================ */
CREATE TABLE dbo.Lecturer
(
    lecturer_id  INT           NOT NULL,
    first_name   VARCHAR(50)   NOT NULL,
    last_name    VARCHAR(50)   NOT NULL,
    department   VARCHAR(100)  NOT NULL,
    email        VARCHAR(150)  NULL,

    CONSTRAINT PK_Lecturer
        PRIMARY KEY (lecturer_id),

    CONSTRAINT UQ_Lecturer_Email
        UNIQUE (email)
);
GO

/* ============================================================
   3. COURSE
   One Lecturer may teach many Courses.
   A Course may temporarily have no Lecturer.
   ============================================================ */
CREATE TABLE dbo.Course
(
    course_id    INT           NOT NULL,
    course_name  VARCHAR(150)  NOT NULL,
    credits      INT           NOT NULL,
    lecturer_id  INT           NULL,

    CONSTRAINT PK_Course
        PRIMARY KEY (course_id),

    CONSTRAINT UQ_Course_Name
        UNIQUE (course_name),

    CONSTRAINT CK_Course_Credits
        CHECK (credits BETWEEN 1 AND 12),

    CONSTRAINT FK_Course_Lecturer
        FOREIGN KEY (lecturer_id)
        REFERENCES dbo.Lecturer(lecturer_id)
);
GO

/* ============================================================
   4. ENROLLMENT
   This junction table resolves the many-to-many relationship
   between Student and Course.
   ============================================================ */
CREATE TABLE dbo.Enrollment
(
    enrollment_id  INT           NOT NULL,
    student_id     INT           NOT NULL,
    course_id      INT           NOT NULL,
    semester       VARCHAR(20)   NOT NULL,
    academic_year  INT           NOT NULL,
    grade           DECIMAL(5,2) NULL,

    CONSTRAINT PK_Enrollment
        PRIMARY KEY (enrollment_id),

    CONSTRAINT FK_Enrollment_Student
        FOREIGN KEY (student_id)
        REFERENCES dbo.Student(student_id),

    CONSTRAINT FK_Enrollment_Course
        FOREIGN KEY (course_id)
        REFERENCES dbo.Course(course_id),

    CONSTRAINT UQ_Enrollment_StudentCourseTerm
        UNIQUE (student_id, course_id, semester, academic_year),

    CONSTRAINT CK_Enrollment_Semester
        CHECK (semester IN ('Fall', 'Spring', 'Summer')),

    CONSTRAINT CK_Enrollment_AcademicYear
        CHECK (academic_year BETWEEN 2020 AND 2100),

    CONSTRAINT CK_Enrollment_Grade
        CHECK (grade IS NULL OR grade BETWEEN 0.00 AND 100.00)
);
GO

/* ============================================================
   POPULATE STUDENT

   Student 13 intentionally has no Enrollment.
   Mathematics intentionally has no matching Lecturer department.
   ============================================================ */
INSERT INTO dbo.Student
(
    student_id,
    first_name,
    last_name,
    birth_date,
    major,
    gpa,
    enrollment_year,
    is_active
)
VALUES
(1,  'Nino',     'Beridze',       '2007-03-14', 'Computer Science', 3.75, 2025, 1),
(2,  'Luka',     'Gelashvili',    '2006-11-02', 'Business',         3.20, 2025, 1),
(3,  'Ana',      'Maisuradze',    '2007-06-21', 'Computer Science', 3.95, 2025, 1),
(4,  'Giorgi',   'Kapanadze',     '2006-08-09', 'Economics',        2.85, 2024, 1),
(5,  'Mariam',   'Lomidze',       '2007-01-30', 'Computer Science', 3.60, 2025, 1),
(6,  'Saba',     'Chikovani',     '2006-05-17', 'Business',         3.10, 2024, 1),
(7,  'Elene',    'Khutsishvili',  '2007-09-11', 'Economics',        3.88, 2025, 1),
(8,  'Nikoloz',  'Dvali',         '2006-12-25', 'Computer Science', 2.70, 2024, 0),
(9,  'Tamar',    'Japaridze',     NULL,         'Business',         NULL, 2025, 1),
(10, 'Andria',   'Gogoladze',     '2007-04-05', 'Computer Science', 3.45, 2025, 1),
(11, 'Salome',   'Mchedlishvili', '2006-10-18', 'Economics',        3.32, 2024, 1),
(12, 'Dato',     'Abashidze',     '2007-07-07', 'Business',         2.95, 2025, 1),
(13, 'Ketevan',  'Metreveli',     '2007-02-16', 'Mathematics',      3.50, 2025, 1);
GO

/* ============================================================
   POPULATE LECTURER

   Lecturer 104 intentionally teaches no Course.
   Engineering intentionally has no matching Student major.
   ============================================================ */
INSERT INTO dbo.Lecturer
(
    lecturer_id,
    first_name,
    last_name,
    department,
    email
)
VALUES
(101, 'Maya',   'Kiknadze',      'Computer Science', 'maya.kiknadze@university.edu'),
(102, 'David',  'Nadiradze',     'Business',         'david.nadiradze@university.edu'),
(103, 'Sandro', 'Gvaramia',      'Economics',        'sandro.gvaramia@university.edu'),
(104, 'Natia',  'Lortkipanidze', 'Computer Science', NULL),
(105, 'Irakli', 'Chanturia',     'Engineering',      'irakli.chanturia@university.edu');
GO

/* ============================================================
   POPULATE COURSE

   Course 206 intentionally has no Lecturer.
   Lecturer 101 intentionally teaches several Courses.
   ============================================================ */
INSERT INTO dbo.Course
(
    course_id,
    course_name,
    credits,
    lecturer_id
)
VALUES
(201, 'Introduction to Database Systems', 6, 101),
(202, 'Programming Fundamentals',         6, 101),
(203, 'Principles of Economics',          5, 103),
(204, 'Introduction to Business',         5, 102),
(205, 'Data Analysis Fundamentals',       6, 101),
(206, 'Academic Writing',                 4, NULL);
GO

/* ============================================================
   POPULATE ENROLLMENT

   Several Students have multiple rows. This allows students to
   observe one-to-many row multiplication after a JOIN.
   ============================================================ */
INSERT INTO dbo.Enrollment
(
    enrollment_id,
    student_id,
    course_id,
    semester,
    academic_year,
    grade
)
VALUES
(1001, 1,  201, 'Fall',   2026, 91.00),
(1002, 1,  202, 'Fall',   2026, 87.00),
(1003, 2,  204, 'Fall',   2026, 78.00),
(1004, 2,  201, 'Fall',   2026, 73.00),
(1005, 3,  201, 'Fall',   2026, 98.00),
(1006, 3,  202, 'Fall',   2026, 95.00),
(1007, 3,  205, 'Spring', 2027, NULL),
(1008, 4,  203, 'Fall',   2026, 69.00),
(1009, 5,  201, 'Fall',   2026, 89.00),
(1010, 5,  205, 'Spring', 2027, NULL),
(1011, 6,  204, 'Fall',   2026, 82.00),
(1012, 7,  203, 'Fall',   2026, 94.00),
(1013, 8,  201, 'Fall',   2026, 61.00),
(1014, 9,  204, 'Fall',   2026, NULL),
(1015, 10, 201, 'Fall',   2026, 86.00),
(1016, 10, 202, 'Fall',   2026, 90.00),
(1017, 11, 203, 'Fall',   2026, 84.00),
(1018, 12, 204, 'Fall',   2026, 76.00);
GO

/* ============================================================
   VERIFY THE SETUP
   Expected counts:
     Student    13
     Lecturer    5
     Course      6
     Enrollment 18
   ============================================================ */
SELECT 'Student' AS TableName, COUNT(*)
FROM dbo.Student
UNION ALL
SELECT 'Lecturer', COUNT(*)
FROM dbo.Lecturer
UNION ALL
SELECT 'Course', COUNT(*)
FROM dbo.Course
UNION ALL
SELECT 'Enrollment', COUNT(*)
FROM dbo.Enrollment;
GO

/* Verify rows needed by the Lecture 6 exercises. */

-- Student without an enrollment:
SELECT s.student_id, s.first_name, s.last_name
FROM dbo.Student AS s
LEFT JOIN dbo.Enrollment AS e
    ON s.student_id = e.student_id
WHERE e.enrollment_id IS NULL;

-- Course without a lecturer:
SELECT c.course_id, c.course_name
FROM dbo.Course AS c
LEFT JOIN dbo.Lecturer AS l
    ON c.lecturer_id = l.lecturer_id
WHERE l.lecturer_id IS NULL;

-- Lecturers without a course:
SELECT l.lecturer_id, l.first_name, l.last_name
FROM dbo.Lecturer AS l
LEFT JOIN dbo.Course AS c
    ON l.lecturer_id = c.lecturer_id
WHERE c.course_id IS NULL;
GO

PRINT 'UniversityDB is ready for Lecture 6.';
GO


-- Task 1  INNER JOIN
-- Return course_id, course_name and the lecturer full name.
-- Join dbo.Course to dbo.Lecturer through lecturer_id.
-- Explain why Academic Writing does or does not appear.

-- Write your query here:


SELECT
	c.course_id,
	c.course_name,
	CONCAT(l.first_name, ' ' , l.last_name) AS lecturer_full_name
FROM dbo.Course AS c
INNER JOIN dbo.Lecturer AS l
    ON l.lecturer_id = c.lecturer_id;



 -- Task 2  PK and FK logic
-- Join dbo.Enrollment to dbo.Student.
-- Return enrollment_id, student_id, first_name and last_name.
-- Explain which joined column is the primary key and which is the foreign key.

-- Write your query here:


SELECT 
    e.enrollment_id,
    e.student_id,
    s.first_name,
    s.last_name
FROM dbo.Enrollment  AS e
INNER JOIN dbo.Student AS s
    ON s.student_id = e.student_id;


--Task 4  LEFT JOIN
-- Return every Course and its Lecturer name.
-- Keep courses without an assigned lecturer.
-- Explain why Course must be the left table.

-- Write your query here:


SELECT
    c.course_id,
    c.course_name,
    CONCAT(l.first_name, ' ', l.last_name) AS lecturer_name
FROM dbo.Course AS c
LEFT JOIN dbo.Lecturer AS l
    ON l.lecturer_id = c.lecturer_id;



-- Task 5  RIGHT JOIN
-- Produce the same logical result as Task 4 with RIGHT JOIN.
-- Explain which table is preserved and why many developers prefer LEFT JOIN.

-- Write your query here:



SELECT
    c.course_id,
    c.course_name,
    CONCAT(l.first_name, ' ', l.last_name) AS lecturer_name
FROM dbo.Lecturer AS l
RIGHT JOIN  dbo.Course AS c
    ON l.lecturer_id = c.lecturer_id;




    -- Task 6  FULL JOIN
-- FULL JOIN dbo.Lecturer and dbo.Course by lecturer_id.
-- Return IDs and readable names from both tables.
-- Explain what unmatched rows from each side look like.

-- Write your query here:

SELECT
    l.lecturer_id,
    CASE
        WHEN 
            l.lecturer_id IS NULL THEN NULL
        ELSE
            CONCAT(l.first_name, ' ' ,l.last_name) 
    END AS full_name,

    c.course_id,
    c.course_name
FROM dbo.Lecturer AS l
FULL JOIN dbo.Course AS c
    ON c.lecturer_id = l.lecturer_id;



-- Task 7  Multiple tables
-- Join Enrollment, Student and Course.
-- Return StudentName, CourseName, semester, academic_year and grade.
-- Explain why Enrollment is the bridge between Student and Course.

-- Write your query here:



SELECT
    e.enrollment_id,
    s.student_id,
    CONCAT(s.first_name, ' ', s.last_name) AS student_name,
    e.semester,
    e.academic_year,
    e.grade
FROM dbo.Enrollment AS e
INNER JOIN dbo.Student AS s
    ON s.student_id = e.student_id
INNER JOIN dbo.Course AS c
    ON c.course_id = e.course_id;
    



-- Task 8  Four tables
-- Extend Task 7 by adding Lecturer.
-- Keep a course even if its lecturer is NULL.
-- Explain why the last join should be LEFT JOIN.

-- Write your query here:


SELECT
    e.enrollment_id,
    s.student_id,
    CONCAT(s.first_name, ' ', s.last_name) AS student_name,
    e.semester,
    e.academic_year,
    e.grade,
    l.lecturer_id
FROM dbo.Enrollment AS e
INNER JOIN dbo.Student AS s
    ON s.student_id = e.student_id
INNER JOIN dbo.Course AS c
    ON c.course_id = e.course_id
LEFT JOIN dbo.Lecturer AS l
    ON l.lecturer_id = c.lecturer_id;



    -- Task 9  Row multiplication
-- Join Student to Enrollment.
-- Return student_id, StudentName and enrollment_id.
-- Count rows before and after the join.
-- Explain why a student can appear several times.

-- Write your queries here:

SELECT COUNT(*) FROM dbo.Student;  --13
SELECT COUNT(*) FROM dbo.Enrollment;  -- 18


SELECT
    s.student_id,
    CONCAT(s.first_name, ' ' , s.last_name) AS StudentName,
    e.enrollment_id
FROM dbo.Student AS s
INNER JOIN dbo.Enrollment AS e
    ON e.student_id  = s.student_id;       -- 18 rows


-- Task 10  Unmatched students
-- Find Students who have no Enrollment rows.
-- Use LEFT JOIN and IS NULL.
-- Explain why you test e.enrollment_id rather than a nullable data column.

-- Write your query here:


SELECT
    s.student_id,
    CONCAT(s.first_name, ' ' , s.last_name) AS StudentName,
    e.enrollment_id
FROM dbo.Student AS s
LEFT JOIN dbo.Enrollment AS e
    ON e.student_id = s.student_id
    
WHERE e.enrollment_id IS NULL;




-- Task 11  Unmatched courses
-- Find Courses with no Lecturer.
-- Return course_id and course_name.
-- Explain which table must be preserved.

-- Write your query here:


SELECT
    c.course_id,
    c.course_name
FROM dbo.Course AS c
LEFT JOIN dbo.Lecturer AS l
    ON l.lecturer_id = c.lecturer_id
WHERE l.lecturer_id IS NULL;




-- Task 12  Unmatched lecturers
-- Find Lecturers who teach no Course.
-- Return lecturer_id and full name.
-- Explain why the filter belongs after the LEFT JOIN.

-- Write your query here:


SELECT
    l.lecturer_id,
    CONCAT(l.first_name, ' ', l.last_name) AS LecturerName
FROM dbo.Lecturer AS l
LEFT JOIN dbo.Course AS c
    ON c.lecturer_id = l.lecturer_id
WHERE c.course_id IS NULL;



-- Task 13  SELF JOIN
-- Pair different Students who share the same major.
-- Use aliases s1 and s2.
-- Prevent self-pairs and mirrored duplicate pairs.
-- Explain the purpose of s1.student_id < s2.student_id.

-- Write your query here:


SELECT
    s1.student_id,
    CONCAT(s1.first_name, ' ' , s1.last_name) AS StudentName1,
    CONCAT(s2.first_name, ' ' , s2.last_name) AS StudentName2,
    s1.major,
    s2.major
FROM dbo.Student AS s1
LEFT JOIN dbo.Student AS s2
    ON s1.major = s2.major
    AND s1.student_id < s2.student_id
    ;



-- Task 14  UNION
-- Combine Student.major and Lecturer.department into one distinct list.
-- Use the output alias AcademicArea.
-- Explain why duplicates disappear.

-- Write your query here:




SELECT
   major AS AcademicArea
FROM dbo.Student
UNION
SELECT
    department
FROM dbo.Lecturer;


-- Task 15  UNION ALL
-- Repeat Task 14 with UNION ALL.
-- Compare its row count with UNION.
-- Explain why duplicate values remain.

-- Write your query here:


SELECT
   major AS AcademicArea
FROM dbo.Student
UNION ALL
SELECT
    department
FROM dbo.Lecturer;


-- Task 16  EXCEPT
-- Return majors used by Students but absent from Lecturer departments.
-- Then reverse the two queries.
-- Explain why the two directions may produce different answers.

-- Write your queries here:



SELECT  
    major
FROM dbo.Student

EXCEPT

SELECT
    department
FROM dbo.Lecturer;

-----------------------------------------------------------------------

-- Task 17  INTERSECT
-- Return academic areas found in both Student and Lecturer.
-- Explain the column count and data-type rule for set operators.

-- Write your query here:



SELECT  
    major
FROM dbo.Student

INTERSECT

SELECT
    department
FROM dbo.Lecturer;


--------------------------------------

-- Task 18  Debugging
-- Correct the query so it returns every Student and any matching Course.
-- Keep Students who have no enrollment.
-- Explain every correction.

SELECT 
    s.first_name, c.course_name
FROM dbo.Student AS s
LEFT JOIN dbo.Enrollment AS e
    ON s.student_id = e.student_id
LEFT JOIN dbo.Course AS c
    ON e.course_id = c.course_id;

-- Write the corrected query here:

