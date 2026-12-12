USE UniversityDB;
GO

-- Task 1  INNER JOIN
-- Return course_id, course_name and the lecturer full name.
-- Join dbo.Course to dbo.Lecturer through lecturer_id.
-- Explain why Academic Writing does or does not appear.

-- Write your query here:

SELECT 
	a.course_id, 
	a.course_name,
	CONCAT(b.first_name, ' ', b.last_name) AS lecturer_full_name
FROM academic.Courses AS a
INNER JOIN academic.CourseOfferings AS ab
	ON a.course_id = ab.course_id
INNER JOIN people.Instructors AS b
	ON ab.instructor_id = b.instructor_id;


-- Task 2  PK and FK logic
-- Join dbo.Enrollment to dbo.Student.
-- Return enrollment_id, student_id, first_name and last_name.
-- Explain which joined column is the primary key and which is the foreign key.

-- Write your query here:


SELECT 
	a.enrollment_id,
	a.student_id,
	b.first_name,
	b.last_name
FROM academic.Enrollments AS a
INNER JOIN people.Students AS b
	ON a.student_id = b.student_id;



-- Task 4  LEFT JOIN
-- Return every Course and its Lecturer name.
-- Keep courses without an assigned lecturer.
-- Explain why Course must be the left table.

-- Write your query here:


SELECT
	c.course_name,
	CONCAT(i.first_name, ' ', i.last_name) AS lecturer_name
FROM academic.Courses AS c
LEFT JOIN academic.CourseOfferings AS ic
	ON c.course_id = ic.course_id
LEFT JOIN people.Instructors AS i
	ON i.instructor_id = ic.instructor_id;

SELECT * FROM academic.Courses; -- for checking

-- because we want to keep all the courses, so it is on the left



-- Task 5  RIGHT JOIN
-- Produce the same logical result as Task 4 with RIGHT JOIN.
-- Explain which table is preserved and why many developers prefer LEFT JOIN.

-- Write your query here:


SELECT
    c.course_name,
    CONCAT(i.first_name, ' ', i.last_name) AS lecturer_name
FROM people.Instructors AS i
RIGHT JOIN academic.CourseOfferings AS ic
    ON i.instructor_id = ic.instructor_id
RIGHT JOIN academic.Courses AS c
    ON c.course_id = ic.course_id;




-- Task 6  FULL JOIN
-- FULL JOIN dbo.Lecturer and dbo.Course by lecturer_id.
-- Return IDs and readable names from both tables.
-- Explain what unmatched rows from each side look like.

-- Write your query here:


SELECT 
	i.instructor_id,
	c.course_id,
	c.course_name
FROM academic.CourseOfferings AS ci
FULL JOIN academic.Courses AS c
	ON ci.course_id = c.course_id
FULL JOIN people.Instructors AS i
	ON i.instructor_id = ci.instructor_id;




-- Task 7  Multiple tables
-- Join Enrollment, Student and Course.
-- Return StudentName, CourseName, semester, academic_year and grade.
-- Explain why Enrollment is the bridge between Student and Course.

-- Write your query here:


SELECT 
	CONCAT(s.first_name, ' ', s.last_name) AS StudentName,
	c.course_name,
	e.final_grade

FROM academic.CourseOfferings AS ce
INNER JOIN academic.Courses AS c
	ON c.course_id = ce.course_id
INNER JOIN academic.Enrollments AS e
	ON e.student_id = s.student_id
