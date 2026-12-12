USE master;
GO

IF DB_ID('Lecture4PracticeDB') IS NOT NULL
BEGIN
    ALTER DATABASE Lecture4PracticeDB SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE Lecture4PracticeDB;
END;
GO

CREATE DATABASE Lecture4PracticeDB;
GO
USE Lecture4PracticeDB;
GO

------------------------------------------------------
-- Task 1
-- Create dbo.Author.
-- Required attributes:
-- author_id INT generated automatically and used as the PK
-- first_name VARCHAR(50) required
-- last_name VARCHAR(50) required
-- email VARCHAR(150) required and unique
-- created_at DATETIME2 required with current date/time as default

-- Write the CREATE TABLE statement here:

-- WHY IS AUTHOR AN ENTITY?
-- WHY IS EACH COLUMN AN ATTRIBUTE?
GO

CREATE TABLE dbo.Author 
(
    author_id  INT IDENTITY(1,1) PRIMARY KEY,
    first_name VARCHAR(50)  NOT NULL,
    last_name  VARCHAR(50)  NOT NULL,
    email      VARCHAR(150) NOT NULL  
        CONSTRAINT EMAIL_UNIQUE UNIQUE,
    created_at DATETIME2    NOT NULL
        CONSTRAINT CREATED_AT_DEFAULT DEFAULT GETDATE()
);


-------------------------------------------------------------------

-- Task 2  CHECK and DEFAULT
-- Create dbo.Book.
-- Required attributes:
-- book_id INT IDENTITY primary key
-- title VARCHAR(200) NOT NULL
-- price DECIMAL(10,2) NOT NULL and greater than or equal to 0
-- publication_year INT NULL and between 1900 and 2100
-- is_available BIT NOT NULL with default 1

-- Write the CREATE TABLE statement here:

-- WHY IS CHECK USED FOR PRICE AND PUBLICATION YEAR?
-- WHY IS DEFAULT USED FOR IS_AVAILABLE?
GO

CREATE TABLE dbo.Book 
(
    book_id          INT IDENTITY(1,1) PRIMARY KEY,
    title            VARCHAR(200)  NOT NULL,
    price            DECIMAL(10,2) NOT NULL
        CONSTRAINT PRICE CHECK (price >= 0),
    publication_year INT           NULL
        CONSTRAINT PUBLICATION_YEAR CHECK (publication_year BETWEEN 1900 AND 2100),
    is_available     BIT           NOT NULL
        CONSTRAINT IS_AVALIABLE_DEFAULT DEFAULT 1
);


---------------------------------------------------------------------------

-- Task 3  One to many
-- Add author_id to dbo.Book.
-- Create a foreign key from Book.author_id to Author.author_id.
-- Make author_id NOT NULL.
-- This creates one Author to many Books.

-- Write the ALTER TABLE statements here:

-- WHY IS THE FOREIGN KEY STORED IN BOOK?
-- WHICH TABLE IS THE ONE SIDE?
-- WHICH TABLE IS THE MANY SIDE?
GO


ALTER TABLE dbo.Book
ADD author_id INT NOT NULL ;

ALTER TABLE dbo.Book
ADD CONSTRAINT FK_AUTHOR_ID
    FOREIGN KEY (author_id)
    REFERENCES dbo.Author(author_id)

;


-----------------------------------------------------------------------------


-- Task 4  One to one
-- Create dbo.AuthorProfile.
-- Use author_id as both the primary key and a foreign key to Author.
-- Add biography VARCHAR(500) NULL and website VARCHAR(200) NULL.

-- Write the CREATE TABLE statement here:

-- WHY DOES USING AUTHOR_ID AS THE PK PREVENT TWO PROFILES?
-- HOW DOES THE FK PROTECT REFERENTIAL INTEGRITY?
GO


CREATE TABLE dbo.AuthorProfile 
(
    author_id INT PRIMARY KEY,
    bibliography VARCHAR(500) NULL,
    website VARCHAR(200) NULL,

    FOREIGN KEY (author_id) 
    REFERENCES dbo.Author(author_id)

);


-----------------------------------------------------------------------

-- Task 5  Second entity
-- Create dbo.Member.
-- member_id INT IDENTITY primary key
-- first_name and last_name required
-- email required and unique
-- joined_at required with the current date/time as default

-- Write the CREATE TABLE statement here:

-- WHY SHOULD EMAIL BE UNIQUE?
GO


CREATE TABLE dbo.Member
(
    member_id  INT IDENTITY(1,1) 
        CONSTRAINT PK_MEMBER_ID PRIMARY KEY,
    first_name VARCHAR(50)  NOT NULL,
    last_name  VARCHAR(50)  NOT NULL,
    email      VARCHAR(50)  NOT NULL UNIQUE,
    joined_at  DATETIME2    NOT NULL
        CONSTRAINT DF_JOINED_AT DEFAULT GETDATE()

);


--------------------------------------------------------------------

-- Task 6  Many to many junction table
-- A Member can borrow many Books.
-- A Book can be borrowed by many Members over time.
-- Create dbo.Borrowing as the junction table.
-- Include:
-- borrowing_id IDENTITY PK
-- member_id FK NOT NULL
-- book_id FK NOT NULL
-- borrowed_at DATETIME2 default current date/time
-- due_date DATE NOT NULL
-- returned_at DATETIME2 NULL
-- CHECK that due_date is not earlier than CAST(borrowed_at AS DATE)

-- Write the CREATE TABLE statement here:

-- WHY IS BORROWING A JUNCTION TABLE?
-- WHICH ATTRIBUTES DESCRIBE THE RELATIONSHIP ITSELF?
GO

CREATE TABLE dbo.Borrowing
(
    borrowing_id INT IDENTITY(1,1) 
        CONSTRAINT PK_BORROWING_ID PRIMARY KEY,
    member_id INT NOT NULL,
    book_id INT NOT NULL,
    borrowed_at DATETIME2 
        CONSTRAINT DF_BORROWED_AT DEFAULT GETDATE(),
    due_date DATE NOT NULL,
    returned_at DATETIME2 NULL,

     CONSTRAINT FK_BORROWING_MEMBER
        FOREIGN KEY (member_id)
        REFERENCES dbo.Member(member_id),

    CONSTRAINT FK_BORROWING_BOOK
        FOREIGN KEY (book_id)
        REFERENCES dbo.Book(book_id),

    CONSTRAINT CHECK_DUE_DATE CHECK (due_date >= CAST(borrowed_at AS DATE))
);

-------------------------------------------------------------

-- Task 7  Insert valid data
-- Insert two Authors, three Books and two Members.
-- Do not manually insert values into IDENTITY columns.
-- Insert at least three valid Borrowing rows.

-- Write the INSERT statements here:

-- WHY CAN IDENTITY COLUMNS BE OMITTED?
GO

INSERT INTO dbo.Author 
    (first_name, last_name, email, created_at)
VALUES 
    ('NIKOLOZ', 'LORTQIFANIDZE', 'N_LORTQIFANIDZE1@GMAIL.COM', '2026-01-21'),
    ('KONSTANTINE', 'GAMSAXURDIA', 'K_GAMSAXURDIA@GMAIL.COM', '2026-02-11')
    
;

INSERT INTO dbo.Book
    (title, price, publication_year, is_available, author_id)
VALUES 
    ('DIDOSTATIS MARJVENA', 55, 1990, 1, 1),
    ('JAYOS XIZNEBI', 23, 1980, 0, 2),
    ('RAGACA',  29, 1970, 1, 1)
    ;

    
INSERT INTO dbo.Member
    (first_name, last_name, email, joined_at)
VALUES 
    ('vika', 'gelashvili', 'v_gelash@gmail.com', '2025-12-12'),
    ('beqa', 'gelashvili',  'bgela17@gmail.com', '2023-11-19')
    ;

    
INSERT INTO dbo.Borrowing
    (book_id, member_id, borrowed_at, due_date, returned_at)
VALUES 
    (2, 1, '2026-1-1', '2026-12-12', '2026-9-22'),
    (1, 2, '2026-6-1',  '2026-7-1', '2026-6-19'),
    (1, 2, '2026-7-11',  '2026-7-30', '2026-7-29')
    ;

SELECT * FROM dbo.Author;
SELECT * FROM dbo.Book;
SELECT * FROM dbo.Borrowing;
SELECT * FROM dbo.Member;


--------------------------------------------------------------------------
-- Task 8  Referential integrity test
-- Write an INSERT that attempts to borrow book_id 999.
-- Keep the statement commented after testing so the full script can run.

-- Invalid test statement:
--

-- WHAT ERROR DID SQL SERVER RETURN?
-- WHY DID THE FOREIGN KEY REJECT THE ROW?
GO

--INSERT INTO dbo.Book 
--    (book_id, publication_year, is_available)
--VALUES
--    (999, 1987, 0);


--Cannot insert explicit value for identity column in table 'Book' when IDENTITY_INSERT is set to OFF.


----------------------------------------------------------------------------------

-- Task 9  UNIQUE test
-- Write an INSERT that attempts to reuse an existing Member email.
-- Keep the statement commented after testing.

-- Invalid test statement:
--

-- WHY DID UNIQUE REJECT THE ROW?
GO

    
--INSERT INTO dbo.Member
--    (first_name, last_name, email, joined_at)
--VALUES 
--    ('vaxo', 'gelashvili', 'v_gelash@gmail.com', '2021-08-12')
--    ;

-- Violation of UNIQUE KEY constraint 'UQ__Member__AB6E6164BFBAF34C'. Cannot insert
-- duplicate key in object 'dbo.Member'. The duplicate key value is (v_gelash@gmail.com).  



------------------------------------------------------------

-- Task 10  NOT NULL and CHECK tests
-- Write one invalid INSERT that omits Book.title.
-- Write another invalid INSERT with a negative Book.price.
-- Keep both statements commented after testing.

-- NOT NULL test:
--
-- CHECK test:
--

-- EXPLAIN BOTH ERRORS:
GO

--INSERT INTO dbo.Book
--    (title, price, publication_year, is_available, author_id)
--VALUES 
--    (55, 1991, 0, 1)
--    ;

--There are more columns in the INSERT statement than values 
--specified in the VALUES clause. The number of values in the
--VALUES clause must match the number of columns specified in the INSERT statement.



--INSERT INTO dbo.Book
--    (title, price, publication_year, is_available, author_id)
--VALUES 
--    ('TAMASHI CHVAVIS YANASHI', -57, 1999, 0, 2)
--    ;

-- The INSERT statement conflicted with the CHECK constraint "PRICE". The conflict
-- occurred in database "Lecture4PracticeDB", table "dbo.Book", column 'price'.

---------------------------------------------------------------------------

-- Task 11  ALTER TABLE add
-- Add isbn VARCHAR(20) NULL to dbo.Book.
-- Add a UNIQUE constraint for isbn.

-- Write the ALTER TABLE statements here:

-- WHY IS ISBN UNIQUE?
-- WHY MAY ISBN INITIALLY ALLOW NULL?
GO

ALTER TABLE dbo.Book
ADD isbn VARCHAR(20) NULL;

---------------------------------------------------------------------------

-- Task 12  ALTER TABLE change rule
-- Add a CHECK constraint that limits Book.price to 5000 or less.
-- Insert or update data to prove that a value above 5000 is rejected.
-- Keep the invalid statement commented after testing.

-- Write the ALTER TABLE statement here:

-- Invalid test statement:
--

-- WHY IS A NAMED CONSTRAINT USEFUL?
GO

ALTER TABLE dbo.Book
ADD CONSTRAINT PRICE_LIMIT 
    CHECK ( Book.price < 5000 );

--INSERT INTO dbo.Book
--    (title, price, publication_year, is_available, author_id)
--VALUES
--    ('pepe da bubu', 7900 ,2026, 1, 1 );

-- The INSERT statement conflicted with the CHECK constraint
-- "PRICE_LIMIT". The conflict occurred in database
-- "Lecture4PracticeDB", table "dbo.Book", column 'price'.


-------------------------------------------------------------------

-- Task 13  DROP dependency
-- Attempt to drop dbo.Member while dbo.Borrowing still references it.
-- Record the error as a comment.
-- Then write the correct DROP TABLE order for Borrowing and Member.
-- Do not execute the successful DROP statements until Task 15.

-- Attempted statement:
--
-- ERROR EXPLANATION:
--
-- Correct dependency order:
--
GO


-- DROP TABLE dbo.Member;

-- Could not drop object 'dbo.Member' because it is
-- referenced by a FOREIGN KEY constraint.

--DROP TABLE dbo.Borrowing;
--DROP TABLE dbo.Member;

------------------------------------------------------------------------

-- Task 14  ER diagram description
/* Draw a basic ER diagram for your model.

Include these entities:
Author, AuthorProfile, Book, Member, Borrowing

Show:
Author 1 ---- many Book
Author 1 ---- 0 or 1 AuthorProfile
Member many ---- many Book through Borrowing

Mark every PK and FK.
Write the diagram on paper or in a diagram tool, then explain below:
*/

-- WHY IS AUTHORPROFILE ONE-TO-ONE?
-- WHY DOES BORROWING RESOLVE MANY-TO-MANY?
-- WHICH TABLES ARE PARENTS AND WHICH ARE CHILDREN?
GO
-------------------------------------------------------------------

-- Task 15  Clean up safely
-- Drop every table in an order that respects foreign keys.
-- Then drop Lecture4PracticeDB.

-- Write the DROP TABLE statements here:

-- Write the database cleanup statements here:

-- WHY MUST CHILD TABLES BE DROPPED FIRST?
GO


DROP TABLE dbo.Borrowing;
DROP TABLE dbo.Book;
DROP TABLE dbo.AuthorProfile;
DROP TABLE dbo.Author;
DROP TABLE dbo.Member;

--------------------------------------------------------------------