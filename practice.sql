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




