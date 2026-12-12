USE UniversityDB;
GO

SELECT 
	CONCAT(first_name, ' ', last_name) AS full_name,
	COALESCE(major, 'not aasigned') AS major,
	gpa
FROM dbo.Student
WHERE gpa >= (
	SELECT AVG(gpa)
	FROM dbo.Student
);


SELECT 
	CONCAT(s.first_name, ' ', s.last_name),
	s.major,
	s.gpa,
	e.academic_year
FROM dbo.Student AS s
JOIN dbo.Enrollment AS e
	ON e.student_id = s.student_id
WHERE e.academic_year >= 2024
AND s.gpa = 3.6;

	


SELECT 
	first_name,
	major,
	gpa
FROM dbo.Student
WHERE student_id IN (
	SELECT student_id
	FROM dbo.Enrollment
	WHERE academic_year = 2025
);




SELECT 
	first_name,
	major,
	gpa
FROM dbo.Student
WHERE student_id NOT IN (
	SELECT student_id
	FROM dbo.Enrollment
	WHERE academic_year = 2025
);



SELECT 
	s.first_name,
	s.major,
	s.gpa
FROM dbo.Student AS s
WHERE student_id NOT IN (
	SELECT student_id
	FROM dbo.Enrollment AS e
	WHERE e.grade IS NOT NULL
);



SELECT 
	s.student_id,
	s.major,
	s.gpa
FROM dbo.Student AS s
WHERE EXISTS (
	SELECT 'this is the output because we have data'
	FROM dbo.Enrollment AS e
	WHERE e.academic_year = 2025
);
	



SELECT 
	s.student_id,
	s.major,
	s.gpa
FROM dbo.Student AS s
WHERE EXISTS (
	SELECT 'this is the output because we have data'
	FROM dbo.Enrollment AS e
	WHERE e.student_id = s.student_id
	AND e.academic_year = 2025
);








------------------------------------------------------------------------------

-- 1  Scalar subquery
/* TASK: Return Students whose GPA is higher than the overall average GPA.
Show student_id, full name and gpa. Sort highest GPA first.

WHY is the inner query scalar?
*/

/* WRITE YOUR QUERY BELOW */

SELECT
	student_id,
	CONCAT(first_name, ' ' , last_name) AS full_name,
	gpa
FROM dbo.Student 
WHERE gpa > (
	SELECT  AVG(gpa) AS GPA
	FROM dbo.Student

)
ORDER BY gpa DESC;


-- this is scalar subquery because it returns only one value


-------------------------------------------------------------------------------------


--2  Scalar subquery in SELECT
/* TASK: Show every Course with credits and the overall average credits.
Use a scalar subquery as a selected column.

WHY does the same average appear on every row?
*/

/* WRITE YOUR QUERY BELOW */


SELECT 
	course_id,
	course_name,
	credits,
	(SELECT AVG(credits) 
	FROM dbo.Course) AS average_credits
FROM dbo.Course
;


-------------------------------------------------------------------

-- 3  Multi-row subquery with IN
/* TASK: Return Students enrolled in at least one 6-credit Course.
Use IN and a multi-row subquery.

WHAT values does the inner query return?
*/

/* WRITE YOUR QUERY BELOW */



SELECT 
	DISTINCT s.student_id,
	CONCAT(s.first_name, ' ', s.last_name) AS student_name,
	s.gpa
FROM dbo.Student AS s
WHERE s.student_id IN (
	SELECT e.student_id
	FROM dbo.Enrollment AS e
	LEFT JOIN dbo.Course AS c
		ON e.course_id = c.course_id
	WHERE c.credits >=6 );


-------------------------------------------------------------------

-- 4  Safe NOT IN
/* TASK: Return Lecturers who are not assigned to any Course.
Use NOT IN and remove NULL from the inner result.

WHY does the NULL filter matter?
*/

/* WRITE YOUR QUERY BELOW */

SELECT
	l.lecturer_id,
	CONCAT(l.first_name, ' ', l.last_name) AS lecturer_name
FROM dbo.Lecturer AS l
WHERE l.lecturer_id IN (
	SELECT k.lecturer_id
	FROM dbo.Course AS c
	RIGHT JOIN dbo.Lecturer AS k
		ON k.lecturer_id = c.lecturer_id
	WHERE c.course_id IS NULL);


SELECT
	l.lecturer_id,
	CONCAT(l.first_name, ' ', l.last_name) AS lecturer_name
FROM dbo.Lecturer AS l
WHERE l.lecturer_id NOT IN (
	SELECT k.lecturer_id
	FROM dbo.Course AS c
	RIGHT JOIN dbo.Lecturer AS k
		ON k.lecturer_id = c.lecturer_id
	WHERE c.course_id IS NOT NULL);

--------------------------------------------------------------------

-- 5  EXISTS
/* TASK: Return Courses with at least one Enrollment having a known grade.
Use EXISTS.

WHY is SELECT 1 sufficient?
*/

/* WRITE YOUR QUERY BELOW */


SELECT 
	c.course_id,
	c.course_name
FROM dbo.Course AS c
WHERE EXISTS (
	SELECT 1
	FROM dbo.Enrollment AS e
	WHERE e.course_id = c.course_id
	AND e.grade IS NOT NULL
);

------------------------------------------------------------------------

-- 6  NOT EXISTS
/* TASK: Return Students with no Enrollment.
Use NOT EXISTS.

WHY is this safer than NOT IN when NULL may appear?
*/

/* WRITE YOUR QUERY BELOW */



SELECT 
	s.student_id,
	s.first_name,
	s.last_name
FROM dbo.Student AS s
WHERE NOT EXISTS (
	SELECT 1
	FROM dbo.Enrollment AS e
	WHERE e.student_id = s.student_id
	);


	SELECT * FROM dbo.Enrollment;
	SELECT * FROM dbo.Student;

	SELECT * FROM dbo.Student AS s
	LEFT JOIN dbo.Enrollment AS e
	ON s.student_id = e.student_id;

-----------------------------------------------------------------------

-- 7  Correlated EXISTS
/* TASK: Return Lecturers who teach at least one 6-credit Course.
Use correlated EXISTS.

WHICH outer column is referenced inside?
*/

/* WRITE YOUR QUERY BELOW */


SELECT 
	l.lecturer_id,
	l.first_name,
	l.last_name
FROM dbo.Lecturer AS l
WHERE EXISTS (
	SELECT 1
	FROM dbo.Course AS c
	WHERE c.lecturer_id = l.lecturer_id
	AND c.credits >= 6);



------------------------------------------------------------------------------------------

-- 8  Correlated scalar subquery
/* TASK: Show every Course with a calculated EnrollmentCount.
Use a correlated scalar subquery in SELECT. Empty Courses must show 0.

WHY does COUNT return one scalar value?
*/

/* WRITE YOUR QUERY BELOW */


SELECT
	c.course_id,
	c.course_name,
	(
	SELECT 
		CASE 
			WHEN COUNT(*) = 0 THEN 0
			ELSE COUNT(*)
		END 
	FROM dbo.Enrollment AS e
	WHERE e.course_id = c.course_id
	) AS EnrollmentCount 
FROM dbo.Course AS c;


--------------------------------------------------------------

--  9  Correlated comparison
/* TASK: Return Students whose GPA exceeds their own major's average.
Use a correlated scalar subquery.

WHY can the average differ for each Student?
*/

/* WRITE YOUR QUERY BELOW */


SELECT 
	s.student_id,
	s.first_name,
	s.major,
	s.gpa
FROM dbo.Student AS s
WHERE s.gpa >
	(   SELECT AVG(k.gpa)
		FROM dbo.Student AS k
		WHERE k.major = s.major);


SELECT 
    s.student_id,
    s.first_name,
    s.major,
    s.gpa
FROM dbo.Student AS s
WHERE s.gpa > (
    SELECT AVG(k.gpa)
    FROM dbo.Student AS k
    WHERE k.major = s.major
);




-----------------------------------------------------------------

-- 10  Derived table
/* TASK: Build a derived table with student_id, EnrollmentCount and AverageGrade.
In the outer query, keep Students with at least two Enrollments.

WHY does the derived table need an alias?
*/

/* WRITE YOUR QUERY BELOW */


SELECT 
	grades.student_id,
	grades.AverageGrade
FROM (
	SELECT
		student_id,
		COUNT(student_id) as EnrollmentCount,
		AVG(grade) AS AverageGrade
	
	FROM dbo.Enrollment
	GROUP BY student_id

	) AS grades

WHERE EnrollmentCount >= 2;



------------------------------------------------
--- 11  Basic CTE
/* TASK: Rewrite Task 10 using a CTE named StudentSummary.

HOW does the CTE improve readability?
*/

/* WRITE YOUR QUERY BELOW */



WITH StudentSummary AS (
		SELECT
		student_id,
		COUNT(student_id) as EnrollmentCount,
		AVG(grade) AS AverageGrade
	
	FROM dbo.Enrollment
	GROUP BY student_id
)

SELECT 
	student_id,
	AverageGrade
FROM StudentSummary
WHERE EnrollmentCount >= 2;


---------------------------------------------------------------------------------

---- 12  CTE plus JOIN
/* TASK: Create a CTE summarizing EnrollmentCount and AverageGrade by course_id.
LEFT JOIN it to Course so Course 206 appears. Show 0 with COALESCE.

WHY is LEFT JOIN required?
*/

/* WRITE YOUR QUERY BELOW */




WITH StudentSummary AS (
		SELECT
		course_id,
		COUNT(*) as EnrollmentCount,
		AVG(grade) AS AverageGrade
	
	FROM dbo.Enrollment
	GROUP BY course_id
)
SELECT
	cs.course_id,
	c.course_name, 
	COALESCE(cs.EnrollmentCount, 0) AS EnrollmentCount,
    COALESCE(cs.AverageGrade, 0) AS AverageGrade
FROM StudentSummary AS cs
RIGHT JOIN dbo.Course AS c
	ON c.course_id = cs.course_id;





	---------------------------------------------------------------------------





-- 13  Multiple CTEs
/* TASK: Use two CTEs:
1. MajorAverage: average known GPA per major.
2. StudentComparison: Student details joined to MajorAverage.
Return Students whose GPA exceeds their major average.

WHAT does each CTE contribute?
*/


WITH  MajorAverage AS

(
			SELECT 
				AVG(gpa) AS average_gpa,
				major
			FROM dbo.Student
			GROUP BY major
),

 StudentComparison AS 
 
 (
			SELECT 
				student_id,
				first_name,
				s.major,
				gpa,
				m.average_gpa
			FROM dbo.Student AS s
			LEFT JOIN MajorAverage AS m
					ON m.major = s.major
)

SELECT 
	*
FROM StudentComparison
WHERE gpa > average_gpa;




---------------------------------------------------------------------------------------------------

---  14  JOIN choice
/* TASK: Return Student names together with Course names.
Use JOIN.

WHY is JOIN clearest when both tables contribute output columns?
*/

/* WRITE YOUR QUERY BELOW */


