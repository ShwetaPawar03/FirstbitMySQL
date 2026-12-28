-- First disable AUTOCOMMIT.

SET AUTOCOMMIT = 0;

-- Check AUTOCOMMIT status.

SELECT @@AUTOCOMMIT;


-- Q1) Start a transaction and insert a new member record.
-- Save the changes permanently using COMMIT.

START TRANSACTION;

INSERT INTO Member
(Member_Id, Member_Name, Join_Date, Membership_Type,
 Membership_Fee, Max_Books_Allowed, Penalty_Amount)
VALUES
(101, 'Rahul Sharma', '2026-12-28', 'Lifetime', 5000, 5, 0);

COMMIT;


-- Q2) Start a transaction and insert a new book record.
-- Undo the insertion using ROLLBACK.

START TRANSACTION;

INSERT INTO Books
(Book_No, Book_Name, Author_Name, Cost, Category)
VALUES
(201, 'SQL Basics', 'John Smith', 500, 'Database');

ROLLBACK;


-- Q3) Start a transaction and update Penalty_Amount.
-- Create a savepoint before update.
-- Rollback to the savepoint.

START TRANSACTION;

SAVEPOINT Before_Update;

UPDATE Member
SET Penalty_Amount = 200
WHERE Member_Id = 101;

ROLLBACK TO SAVEPOINT Before_Update;

COMMIT;


-- Q4) Issue a book to a member and update Max_Books_Allowed.
-- Commit both operations together.

START TRANSACTION;

INSERT INTO Issue
(Lib_Issue_Id, Book_No, Member_Id, Issue_Date, Return_Date)
VALUES
(7010, 101, 101, CURDATE(), NULL);

UPDATE Member
SET Max_Books_Allowed = Max_Books_Allowed - 1
WHERE Member_Id = 101;

COMMIT;


-- Q5) Update book cost, create savepoint and delete an issue record.
-- Rollback only the DELETE operation.

START TRANSACTION;

UPDATE Books
SET Cost = 600
WHERE Book_No = 201;

SAVEPOINT Before_Delete;

DELETE FROM Issue
WHERE Lib_Issue_Id = 7010;

ROLLBACK TO SAVEPOINT Before_Delete;

COMMIT;


-- Q6) Demonstrate that after COMMIT, ROLLBACK cannot undo changes.

START TRANSACTION;

UPDATE Member
SET Penalty_Amount = 300
WHERE Member_Id = 101;

COMMIT;

ROLLBACK;

SELECT *
FROM Member
WHERE Member_Id = 101;


-- Q7) Demonstrate partial rollback using SAVEPOINT.

START TRANSACTION;

UPDATE Member
SET Penalty_Amount = 100
WHERE Member_Id = 101;

SAVEPOINT First_Update;

UPDATE Member
SET Penalty_Amount = 200
WHERE Member_Id = 101;

ROLLBACK TO SAVEPOINT First_Update;

COMMIT;

SELECT *
FROM Member
WHERE Member_Id = 101;