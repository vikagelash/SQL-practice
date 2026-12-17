USE UniversityDB;
GO

--1  Scalar subquery
/* TASK: Return Students whose GPA is higher than the overall average GPA.
Show student_id, full name and gpa. Sort highest GPA first.

WHY is the inner query scalar?
*/

/* WRITE YOUR QUERY BELOW */

SELECT
	student_id,
	CONCAT(first_name, ' ', last_name) AS FullName,
	gpa
FROM dbo.Student
WHERE gpa > (
		SELECT AVG(gpa) AS average
		FROM dbo.Student)
ORDER BY gpa DESC;


--- 2  Scalar subquery in SELECT
/* TASK: Show every Course with credits and the overall average credits.
Use a scalar subquery as a selected column.

WHY does the same average appear on every row?
*/

/* WRITE YOUR QUERY BELOW */


SELECT
	*,
	 (
			SELECT AVG(credits) 
			FROM dbo.Course )  AS average
FROM dbo.Course;


-- 3  Multi-row subquery with IN
/* TASK: Return Students enrolled in at least one 6-credit Course.
Use IN and a multi-row subquery.

WHAT values does the inner query return?
*/

/* WRITE YOUR QUERY BELOW */


SELECT
	*
FROM dbo.Student
WHERE student_id IN (
				SELECT student_id
				FROM dbo.Enrollment AS e
				LEFT JOIN dbo.Course AS c
					ON e.course_id = c.course_id
				WHERE credits = 6);



--- 4  Safe NOT IN
/* TASK: Return Lecturers who are not assigned to any Course.
Use NOT IN and remove NULL from the inner result.

WHY does the NULL filter matter?
*/

/* WRITE YOUR QUERY BELOW */


SELECT
	lecturer_id,
	CONCAT(first_name, ' ' , last_name) AS lecturer_name
FROM dbo.Lecturer
WHERE lecturer_id NOT IN (
				SELECT l.lecturer_id
				FROM dbo.Lecturer AS l
				LEFT JOIN dbo.Course AS c
					ON c.lecturer_id = l.lecturer_id
				WHERE c.course_id IS NOT NULL);



-----------------------------------

--5  EXISTS
/* TASK: Return Courses with at least one Enrollment having a known grade.
Use EXISTS.

WHY is SELECT 1 sufficient?
*/
/* WRITE YOUR QUERY BELOW */



SELECT
	*
FROM dbo.Course AS c
WHERE EXISTS (
			SELECT 1
			FROM dbo.Enrollment AS e
			WHERE e.course_id = c.course_id
			AND e.grade IS NOT NULL);


--- 6  NOT EXISTS
/* TASK: Return Students with no Enrollment.
Use NOT EXISTS.

WHY is this safer than NOT IN when NULL may appear?
*/

/* WRITE YOUR QUERY BELOW */



SELECT
	*
FROM dbo.Student AS s
WHERE NOT EXISTS (
				SELECT 1
				FROM dbo.Enrollment AS e
				WHERE e.student_id = s.student_id);





---- 7  Correlated EXISTS
/* TASK: Return Lecturers who teach at least one 6-credit Course.
Use correlated EXISTS.

WHICH outer column is referenced inside?
*/

/* WRITE YOUR QUERY BELOW */


SELECT
	*
FROM dbo.Lecturer AS l
WHERE EXISTS (
					SELECT 1
					FROM dbo.Course AS c
					WHERE c.lecturer_id = l.lecturer_id
					AND c.credits = 6
					);


--- 8  Correlated scalar subquery
/* TASK: Show every Course with a calculated EnrollmentCount.
Use a correlated scalar subquery in SELECT. Empty Courses must show 0.

WHY does COUNT return one scalar value?
*/

/* WRITE YOUR QUERY BELOW */



SELECT
	*,
	(SELECT COUNT(*)
	FROM dbo.Enrollment AS e
	WHERE e.course_id = c.course_id) AS calced_enrollment
FROM dbo.Course AS c;


--9  Correlated comparison
/* TASK: Return Students whose GPA exceeds their own major's average.
Use a correlated scalar subquery.

WHY can the average differ for each Student?
*/

/* WRITE YOUR QUERY BELOW */


SELECT
	*
FROM dbo.Student AS s
WHERE gpa > (
				SELECT AVG(gpa) AS average
				FROM dbo.Student AS c
				WHERE c.major = s.major);







--10  Derived table
/* TASK: Build a derived table with student_id, EnrollmentCount and AverageGrade.
In the outer query, keep Students with at least two Enrollments.

WHY does the derived table need an alias?
*/

/* WRITE YOUR QUERY BELOW */


SELECT
	derived_table.student_id,
	derived_table.enrollment_counted,
	derived_table.AverageGrade
FROM (
		SELECT 
			student_id,
			COUNT(enrollment_id) AS enrollment_counted,
			AVG(grade) AS AverageGrade
			FROM dbo.Enrollment
			GROUP BY student_id
			
	) AS derived_table
	WHERE derived_table.enrollment_counted  >= 2;





---  11  Basic CTE
/* TASK: Rewrite Task 10 using a CTE named StudentSummary.

HOW does the CTE improve readability?
*/

/* WRITE YOUR QUERY BELOW */


;WITH StudentSummary AS (
			SELECT 
				student_id,
				COUNT(*) AS enrollment_counted,
				AVG(grade) AS AverageGrade
			FROM dbo.Enrollment
			GROUP BY student_id
)
SELECT 
	student_id,
	enrollment_counted,
	AverageGrade
FROM StudentSummary
WHERE enrollment_counted >=2;






------ 12  CTE plus JOIN
/* TASK: Create a CTE summarizing EnrollmentCount and AverageGrade by course_id.
LEFT JOIN it to Course so Course 206 appears. Show 0 with COALESCE.

WHY is LEFT JOIN required?
*/

/* WRITE YOUR QUERY BELOW */



;WITH summarize AS (
				SELECT 
					course_id,
					COUNT(*)  AS EnrollmentCount,
					AVG(grade) AS AverageGrade
				FROM dbo.Enrollment
				GROUP BY course_id
)
SELECT
	c.course_id,
	c.course_name,
	COALESCE(EnrollmentCount,0),
	COALESCE(AverageGrade, 0)
FROM summarize AS s
RIGHT JOIN dbo.Course AS c
	ON c.course_id = s.course_id;




-------- 13  Multiple CTEs
/* TASK: Use two CTEs:
1. MajorAverage: average known GPA per major.
2. StudentComparison: Student details joined to MajorAverage.
Return Students whose GPA exceeds their major average.

WHAT does each CTE contribute?
*/

/* WRITE YOUR QUERY BELOW */




--;WITH MajorAverage AS (

--				SELECT
--					major,
--					AVG(gpa) AS average_gpa
--				FROM dbo.Student
--				GROUP BY major
--), 
--	StudentComparison AS (
	
--				SELECT 
--					s.major,
--					s.student_id
--				FROM dbo.Student AS s
--				LEFT JOIN MajorAverage AS m
--					ON m.major = s.major
--				)

--SELECT *
--FROM StudentComparison
--WHERE gpa > average_gpa;





----- b14  JOIN choice
/* TASK: Return Student names together with Course names.
Use JOIN.

WHY is JOIN clearest when both tables contribute output columns?
*/

/* WRITE YOUR QUERY BELOW */


SELECT
	s.student_id,
	CONCAT(s.first_name, ' ', s.last_name) AS StudentName,
	c.course_name
FROM dbo.Student AS s
LEFT JOIN dbo.Enrollment AS e
	ON e.student_id = s.student_id
LEFT JOIN dbo.Course AS c
	ON c.course_id = e.course_id;


------  15  EXISTS choice
/* TASK: Return Students with at least one Fall 2026 Enrollment.
Use EXISTS and do not return Enrollment columns.

WHY does EXISTS avoid duplicate Students?
*/

/* WRITE YOUR QUERY BELOW */



SELECT
	s.student_id,
	CONCAT(s.first_name, ' ', s.last_name) AS StudentName
FROM dbo.Student AS s
WHERE EXISTS (
				SELECT 1
				FROM dbo.Enrollment AS e
				WHERE e.student_id = s.student_id
				AND e.semester = 'Fall' 
				AND e.academic_year = 2026
				
				)
;
	







-----------------------------------------------------------------------------------------

---- 16  CTE choice
/* TASK: Build a report in readable steps:
1. Summarize known grades by Course.
2. Keep Courses with AverageGrade at least 80.
3. Add Course names in the final query.
Use a CTE.

WHY does a named step help?
*/

/* WRITE YOUR QUERY BELOW */




;WITH summarize_couses AS (
					
					SELECT 
						course_id,
						AVG(grade) AS average ,
						COUNT(grade) AS known_grades
					FROM dbo.Enrollment
					GROUP BY course_id)

SELECT
	s.course_id,
	c.course_name,
	s.average
FROM summarize_couses AS s
LEFT JOIN dbo.Course AS c
	ON c.course_id = s.course_id
WHERE average >= 80;


-----------------------------------------------------------------------------'


--- 17  Debugging and result prediction
/* TASK:
The query below has two syntax errors. Correct it.


Then write the exact result rows for Students with two Enrollments.
Mistake 1:   missing AS 
Mistake 2:    miaaing ; before WITH and missing WHERE logic
Predicted result:
*/

/* WRITE THE CORRECT QUERY BELOW */


;WITH StudentCourses AS
(
    SELECT 
		student_id, 
		COUNT(*) AS CourseCount
    FROM dbo.Enrollment
    GROUP BY student_id
)

SELECT
	student_id, 
	CourseCount
FROM StudentCourses
WHERE CourseCount = 2;