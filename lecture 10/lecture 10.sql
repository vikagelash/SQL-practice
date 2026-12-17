USE UniversityDB;
GO

DROP TABLE IF EXISTS dbo.L10_PracticePerformance;
GO

CREATE TABLE dbo.L10_PracticePerformance
(
    PerformanceID INT PRIMARY KEY,
    EmployeeName  VARCHAR(60) NOT NULL,
    Department    VARCHAR(30) NOT NULL,
    ReviewMonth   DATE NOT NULL,
    Score         INT NOT NULL CHECK (Score BETWEEN 0 AND 100),
    Bonus         DECIMAL(10,2) NOT NULL CHECK (Bonus >= 0)
);

INSERT INTO dbo.L10_PracticePerformance
    (PerformanceID, EmployeeName, Department, ReviewMonth, Score, Bonus)
VALUES
(101,'Tamar','Engineering','2026-08-01',92,1200),
(102,'Dato','Engineering','2026-08-01',85,900),
(103,'Elene','Engineering','2026-09-01',85,950),
(104,'Saba','Finance','2026-08-01',88,1000),
(105,'Natia','Finance','2026-09-01',94,1300),
(106,'Irakli','Finance','2026-10-01',76,600),
(107,'Salome','Marketing','2026-08-01',90,1100),
(108,'Levan','Marketing','2026-09-01',90,1050),
(109,'Keti','Marketing','2026-10-01',82,800),
(110,'Tornike','Engineering','2026-10-01',78,700),
(111,'Natia','Finance','2026-11-01',91,1250),
(112,'Salome','Marketing','2026-11-01',87,980);
GO



---------------------------------------------------------------------------------------------------------------------

-- 1  OVER without partition
--Show every performance row beside the total Bonus across the entire table. 
--Explain why the result keeps every original row.
/* TASK 1: Write your executable T-SQL below.
WHY: Explain the selected window logic and result grain.
*/

-- Your SQL here
GO


SELECT * FROM dbo.L10_PracticePerformance;

SELECT 
    *,
    SUM(Bonus) OVER () AS total_bonus
FROM dbo.L10_PracticePerformance;


------------------

-- 2  Department partition
--Show each row with its Department total Bonus.
--Explain what starts and ends each partition.
/* TASK 2: Write your executable T-SQL below.
WHY: Explain the selected window logic and result grain.
*/

-- Your SQL here
GO

SELECT *,
    SUM(Bonus) OVER (
    PARTITION BY Department) AS Department_total
FROM dbo.L10_PracticePerformance;

--------------------------

-- 3  Multiple aggregate windows
--For every row, display Department count, average Score,
--minimum Score and maximum Score. Explain why GROUP BY is unnecessary.
/* TASK 3: Write your executable T-SQL below.
WHY: Explain the selected window logic and result grain.
*/

-- Your SQL here
GO


SELECT 
    *,
    COUNT(Department) OVER() AS Department_count,
    AVG(Score) OVER() AS average_score,
    MIN(Score) OVER() AS minimum_score,
    MAX(Score) OVER() AS maximum_score
FROM dbo.L10_PracticePerformance;


--------------------------------------

-- 4  ORDER BY inside OVER
--Assign a chronological sequence to each employee’s reviews 
--using ReviewMonth and PerformanceID. Explain the difference between
--this ordering and the final query ORDER BY.
/* TASK 4: Write your executable T-SQL below.
WHY: Explain the selected window logic and result grain.
*/

-- Your SQL here
GO

SELECT 
    *,
    ROW_NUMBER()    OVER(
    PARTITION BY EmployeeName
    ORDER BY ReviewMonth , PerformanceID ) AS ordered
FROM dbo.L10_PracticePerformance;


---------------------------------------

-- 5  ROW_NUMBER by Department
--Number employees inside each Department from highest Score to lowest.
--Add a deterministic tie breaker. Explain why the tie breaker matters.
/* TASK 5: Write your executable T-SQL below.
WHY: Explain the selected window logic and result grain.
*/

-- Your SQL here
GO


SELECT
    *,
    ROW_NUMBER() OVER(
    PARTITION BY Department
    ORDER BY Score DESC, PerformanceID) AS Ordering
FROM dbo.L10_PracticePerformance;


--------------------------------------


-- 6  RANK by Department
-- Rank rows by Score within Department using RANK. Explain what happens after a tie.
/* TASK 6: Write your executable T-SQL below.
WHY: Explain the selected window logic and result grain.
*/

-- Your SQL here
GO


SELECT 
    *,
    RANK() OVER(
    PARTITION BY Department
    ORDER BY Score DESC) AS ordering
FROM dbo.L10_PracticePerformance;


---------------------------------------

-- 7  DENSE_RANK by Department
-- Rank rows by Score within Department using DENSE_RANK. Explain how it differs from RANK.
/* TASK 7: Write your executable T-SQL below.
WHY: Explain the selected window logic and result grain.
*/

-- Your SQL here
GO


SELECT
    *,
    DENSE_RANK() OVER(
        PARTITION BY Department
        ORDER BY Score DESC) AS ordering
FROM dbo.L10_PracticePerformance;


----------------------------------------------

-- 8  Compare ranking functions
-- Return ROW_NUMBER, RANK and DENSE_RANK together for all rows. 
--Identify at least one tie in a SQL comment and explain the three outputs.
/* TASK 8: Write your executable T-SQL below.
WHY: Explain the selected window logic and result grain.
*/

-- Your SQL here
GO


SELECT
    *,
    ROW_NUMBER() OVER( PARTITION BY Department ORDER BY ReviewMonth DESC, Score DESC) AS row_number_rank,
    RANK() OVER( PARTITION BY Department ORDER BY ReviewMonth DESC) AS rank_rank,
    DENSE_RANK() OVER(PARTITION BY Department ORDER BY ReviewMonth DESC ) AS dense_rank_rank
FROM dbo.L10_PracticePerformance;


--------------------------------------------

-- 9  Company running bonus
-- Calculate a running total of Bonus ordered by ReviewMonth and PerformanceID.
--Write the frame explicitly and explain each boundary.
/* TASK 9: Write your executable T-SQL below.
WHY: Explain the selected window logic and result grain.
*/

-- Your SQL here
GO


SELECT
    *,
    SUM(Bonus) OVER(
     ORDER BY ReviewMonth DESC, PerformanceID ASC
     ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) AS total
FROM dbo.L10_PracticePerformance
ORDER BY ReviewMonth DESC, PerformanceID ASC;



-------------------------------------------

-- 10  Department running bonus
-- Restart the running Bonus total for every Department. 
-- Explain which clause restarts it and which clause controls accumulation.
/* TASK 10: Write your executable T-SQL below.
WHY: Explain the selected window logic and result grain.
*/

-- Your SQL here
GO



SELECT
    *,
    SUM(Bonus) OVER(
    PARTITION BY Department
     ORDER BY ReviewMonth DESC, PerformanceID ASC
     ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) AS total
FROM dbo.L10_PracticePerformance
ORDER BY ReviewMonth DESC, PerformanceID ASC;


-------------------------------------------------------------------------------

-- 11  Employee running bonus
--Calculate cumulative Bonus separately for each EmployeeName across months.
--Explain why repeated employees create a useful partition.
/* TASK 11: Write your executable T-SQL below.
WHY: Explain the selected window logic and result grain.
*/

-- Your SQL here
GO


SELECT
    *,
    SUM(Bonus) OVER 
    ( 
    PARTITION BY EmployeeName 
    ORDER BY ReviewMonth
    ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW ) AS Total_bonus
FROM dbo.L10_PracticePerformance;


-----------------------------------------------------------

--12  GROUP BY version
--Return one row per Department with total Bonus and average Score.
--State the result grain in a WHY comment.
/* TASK 12: Write your executable T-SQL below.
WHY: Explain the selected window logic and result grain.
*/

-- Your SQL here
GO


SELECT
    Department,
    SUM(Bonus) AS total_bonus,
    AVG(Score) AS average
FROM dbo.L10_PracticePerformance
GROUP BY Department;

------------------------------------------------------------

-- 13  Window version
--Return every performance row with the same Department total Bonus and average Score. 
--Compare its grain with Task 12.
/* TASK 13: Write your executable T-SQL below.
WHY: Explain the selected window logic and result grain.
*/

SELECT
    *,
    SUM(Bonus)  OVER( PARTITION BY Department ) AS total_bonus,
    AVG(Score)  OVER( PARTITION BY Department ) AS average
FROM dbo.L10_PracticePerformance;


------------------------------------------------------------------------------------------------

-- 14  Top 2 rows per Department
-- Use ROW_NUMBER in a CTE or derived table to return 
--exactly two highest-scoring rows per Department. 
--Use a deterministic tie breaker and explain why direct filtering in WHERE is not possible.
/* TASK 14: Write your executable T-SQL below.
WHY: Explain the selected window logic and result grain.
*/

SELECT * FROM dbo.L10_PracticePerformance;

;WITH summarize AS (
            
            SELECT
                PerformanceID,
                Department,
                Score,
                ROW_NUMBER() OVER( PARTITION BY Department ORDER BY Score DESC, PerformanceID ASC ) AS ranked
            FROM dbo.L10_PracticePerformance
                
                
 )


SELECT *
FROM summarize
WHERE ranked <= 2;




-------------------------------------------------------------------------------------------------
--15  Top 2 score levels including ties
--Use DENSE_RANK to return the top two distinct Score levels per Department. 
--Explain why some departments may return more than two rows.
/* TASK 15: Write your executable T-SQL below.
WHY: Explain the selected window logic and result grain.
*/

-- Your SQL here
GO

;WITH dense_summarize AS (

                        SELECT 
                            PerformanceID,
                            Department,
                            Score,
                            DENSE_RANK() OVER( PARTITION BY Department  ORDER BY Score DESC) AS ranked
                         FROM dbo.L10_PracticePerformance)

SELECT
    *
FROM dense_summarize
WHERE ranked <= 2;




----------------------------------------------------------------------------------------------


--16  Top performer per month
--Return the highest-scoring row for each ReviewMonth.
--Choose ROW_NUMBER or RANK, explain your choice, and state how ties are handled.
/* TASK 16: Write your executable T-SQL below.
WHY: Explain the selected window logic and result grain.
*/

-- Your SQL here
GO

;WITH new AS (
                
                SELECT
                    PerformanceID,
                    Department,
                    ReviewMonth,
                    Score,
                    ROW_NUMBER() OVER( PARTITION BY ReviewMonth ORDER BY Score DESC, PerformanceID ASC) AS ranked
                FROM dbo.L10_PracticePerformance

                )

SELECT *
FROM new
WHERE ranked = 1;



---------------------------------------------------------------------------------------------
--17  Integrated report
--Return every row with Department average Score, difference from that average, 
--Department rank, and Department running Bonus.
--Then filter to the top three rows per Department in an outer query. 
--Explain the logical steps and result grain.
/* TASK 17: Write your executable T-SQL below.
WHY: Explain the selected window logic and result grain.
*/

-- Your SQL here
GO

;WITH integrated_rows AS (
    SELECT
        d.Department,
        d.Score,

        AVG(d.Score) OVER (
            PARTITION BY d.Department
        ) AS average,

        d.Score - AVG(d.Score) OVER (
            PARTITION BY d.Department
        ) AS difference_average,

        RANK() OVER (
            PARTITION BY d.Department
            ORDER BY d.Score DESC
        ) AS department_ranked,

        ROW_NUMBER() OVER (
            PARTITION BY d.Department
            ORDER BY d.Score DESC, d.PerformanceID ASC
        ) AS ranked,

        SUM(d.Bonus) OVER (
            PARTITION BY d.Department
            ORDER BY d.ReviewMonth, d.PerformanceID
            ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
        ) AS running_bonus

    FROM dbo.L10_PracticePerformance AS d
)

SELECT *
FROM integrated_rows
WHERE ranked <= 3;
