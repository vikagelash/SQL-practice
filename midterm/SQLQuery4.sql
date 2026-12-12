---- Question 1   Debug NULL handling   2 points
--Explain why this query does not correctly find missing notes.
--Rewrite it correctly. Then explain how NULL differs from an empty string.
--SELECT CourseID FROM dbo.Courses WHERE Notes = NULL;

-- Null is not a number, it means that we dont have info yet
-- or it does not exist. therefore. =null syntax is incorrect
-- something can not be equal to non existant thing

SELECT CourseID FROM dbo.Courses WHERE Notes IS NULL;



---- Question 2   Debug Boolean logic   2 points
--The intention is to return only IT rows whose Price is below 
--200 or whose Seats is zero. Explain the problem and correct the query.
--SELECT CourseID FROM dbo.Courses
--WHERE Category = 'IT' AND Price < 200 OR Seats = 0;


SELECT CourseID FROM dbo.Courses
WHERE Category = 'IT' AND (Price < 200 OR Seats = 0);

-- in previus code we were applying 3 condition to the courseIDs, 
-- AND executes firstly yhan OR, therefore we have to use () when we
-- have to group the logics. first condition is catalogy = it which
-- should execute and than we have to find courses which price is less
-- than 200 OR seats are 0.

---- Question 2   Debug Boolean logic   2 points
--The intention is to return only IT rows whose Price is below 
--200 or whose Seats is zero. Explain the problem and correct the query.
--SELECT CourseID FROM dbo.Courses
--WHERE Category = 'IT' AND Price < 200 OR Seats = 0;


SELECT CourseID FROM dbo.Courses
WHERE (Category = 'IT' AND Price < 200) OR Seats = 0;

-- in previus code we were applying 3 condition to the courseIDs, 
-- AND executes firstly yhan OR, therefore we have to use () when we
-- have to group logics.


---- Question 3   Explain query processing   2 points
--Why does this query fail? Correct it while keeping the displayed
--alias. State the introductory logical processing order for FROM, 
--WHERE, SELECT, DISTINCT, ORDER BY and TOP.

--SELECT Price * Seats AS TotalValue
--FROM dbo.Courses WHERE TotalValue > 200;


SELECT Price * Seats AS TotalValue
FROM dbo.Courses 
WHERE Price * Seats > 200;

-- AS determines the name but this column name is not changed
-- where is processed before selecting, so where cant udersant what this
-- totalvalue is, 

-- order is: from, where, select, distinct, order by, top




---- Question 4   Normalize a spreadsheet   2 points
--A spreadsheet contains RecordID, LearnerID
--, LearnerName, ModuleID, ModuleName and Score. 
--RecordID is a surrogate primary key; (LearnerID, ModuleID)
--is also a candidate key. Each learner takes each module once.
--LearnerID determines LearnerName; ModuleID determines ModuleName; 
--(LearnerID, ModuleID) determines Score. All cells are atomic. 
--Explain why adding RecordID does not remove the normalization problem. 
--Propose 3NF tables with their PKs and FKs and describe one update anomaly.

--1. record id is manually input id which is not unique as 
--we can plug in 1 student with same cpurse and it can have 
--different record id.             
--2. we have to have student table with student it and student name  
--,     second table modules with module id and module name and third
--table which connects this two tables, studentsmodule table with studet
--id which is foreign keyy, module id which is foreign key and score         
--3. when we update module name we have to update it manually , 
--we may miss some cells




---- Question 5   Explain constraints and SQL tools   2 points
--A proposed Departments table has DepartmentID
--INT IDENTITY(1,1), DepartmentName NVARCHAR(80) 
--and CountryCode CHAR(2). Explain why IDENTITY alone does
--not declare a primary key, and how PK, NOT NULL and UNIQUE
--protect these columns.
--A student says “SSMS stores the database
--and T-SQL is the database server.” Correct both statements.


-- identity generates keys and grows them by 1
-- but it is not written primary key so we can manually add
-- another id with same number
-- primary key should be not null, so writing not null leps us to
-- have this primary key principle.
-- unique also prevents to have the same primary key

--