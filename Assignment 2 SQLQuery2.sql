use Assignment
/* Q1) Create Member, Books and Issue tables WITHOUT constraints */

CREATE TABLE Member (
    Member_Id INT,
    Member_Name VARCHAR(30),
    Member_Address VARCHAR(50),
    Acc_Open_Date DATE,
    Membership_Type VARCHAR(20),
    Fees_Paid DECIMAL(10,2),
    Max_Books_Allowed INT,
    Penalty_Amount DECIMAL(10,2)
);

CREATE TABLE Books (
    Book_No INT,
    Book_Name VARCHAR(30),
    Author_Name VARCHAR(30),
    Cost DECIMAL(10,2),
    Category VARCHAR(15)
);

CREATE TABLE Issue (
    Lib_Issue_Id INT,
    Book_No INT,
    Member_Id INT,
    Issue_Date DATE,
    Return_Date DATE
);

/* Q2) Display the structure of all three tables using DESC */

EXEC sp_help 'Member';

EXEC sp_help 'Books';

EXEC sp_help 'Issue';

/*Q3) Drop the Member table */
DROP TABLE Member;

/*Q4) Create Member table again with constraints */
CREATE TABLE Member (
    Member_Id INT PRIMARY KEY,
    Member_Name VARCHAR(30),
    Member_Address VARCHAR(50),
    Acc_Open_Date DATE,
    Membership_Type VARCHAR(20)
        CHECK (Membership_Type IN
        ('Lifetime', 'Annual', 'Half Yearly', 'Quarterly')),
    Fees_Paid DECIMAL(10,2),
    Max_Books_Allowed INT,
    Penalty_Amount DECIMAL(10,2)
);

/* Q5) Increase Member_Name size from 30 to 40 */

ALTER TABLE Member
ALTER COLUMN Member_Name VARCHAR(40);

/*Q6) Add Reference column to Issue table */

ALTER TABLE Issue
ADD Reference VARCHAR(30);


/*Q7) Drop Reference column from Issue table*/
ALTER TABLE Issue
DROP COLUMN Reference;

/*Q8) Rename Issue table to Lib_Issue*/
EXEC sp_rename 'Issue', 'Lib_Issue';

/*Q9) Insert the given records into Member table*/
INSERT INTO Member
(Member_Id, Member_Name, Member_Address, Acc_Open_Date,
 Membership_Type, Fees_Paid, Max_Books_Allowed, Penalty_Amount)
VALUES
(1, 'Richa Sharma', 'Pune', '2005-12-10',
 'Lifetime', 25000, 5, 50),

(2, 'Garima Sen', 'Pune', GETDATE(),
 'Annual', 1000, 3, NULL);

 /*Q10) Insert at least 5 more records into Member table*/
 INSERT INTO Member
VALUES
(3, 'Amit Patil', 'Mumbai', '2024-01-15',
 'Annual', 1500, 4, 100),

(4, 'Neha Sharma', 'Pune', '2024-02-10',
 'Quarterly', 800, 2, 50),

(5, 'Rahul Verma', 'Nashik', '2024-03-20',
 'Half Yearly', 2000, 5, 200),

(6, 'Priya Shah', 'Mumbai', '2024-04-05',
 'Lifetime', 25000, 10, 0),

(7, 'Karan Joshi', 'Pune', '2024-05-12',
 'Annual', 1200, 3, 100);

  /*Q11) Decrease Member_Name size from 40 to 20*/

ALTER TABLE Member
ALTER COLUMN Member_Name VARCHAR(20);

/*Q12) Add CHECK constraint: Max_Books_Allowed must be less than 100*/
ALTER TABLE Member
ADD CONSTRAINT CHK_MaxBooks
CHECK (Max_Books_Allowed < 100);

/*Q13) Create MemberBackup table using Member table*/
SELECT *
INTO MemberBackup
FROM Member;

/*Q14) Add named constraints*/
ALTER TABLE Member
ADD CONSTRAINT CHK_MaxBooks_Allowed
CHECK (Max_Books_Allowed < 100);

ALTER TABLE Member
ADD CONSTRAINT CHK_Penalty_Amount
CHECK (Penalty_Amount <= 1000);

/*Q15) Drop the Books table*/
DROP TABLE Books;

/*Q16) Create Books table again with constraints*/
CREATE TABLE Books (
    Book_No INT PRIMARY KEY,
    Book_Name VARCHAR(30) NOT NULL,
    Author_Name VARCHAR(30),
    Cost DECIMAL(10,2),
    Category VARCHAR(15)
        CHECK (Category IN
        ('System', 'Fiction', 'Database', 'RDBMS', 'Others', 'Science'))
);


/*Q17) Insert the given records into Books table*/
INSERT INTO Books
VALUES
(101, 'Let Us C', 'Denis Ritchie', 450, 'System'),

(102, 'Oracle Complete Ref', 'Loni', 550, 'Database'),

(103, 'Mastering SQL', 'Loni', 250, 'Database'),

(104, 'PL SQL Ref', 'Scott Urman', 750, 'Database'),

(105, 'National Geographic', 'Adis Scott', 1000, 'Science');


/*Q18) Insert at least 5 more records into Books table*/
INSERT INTO Books
VALUES
(106, 'C Programming', 'Dennis Ritchie', 400, 'System'),

(107, 'Python Basics', 'John Smith', 500, 'Others'),

(108, 'SQL Guide', 'James Lee', 650, 'Database'),

(109, 'Computer Science', 'Mark Taylor', 800, 'Science'),

(110, 'Fiction Stories', 'Robert Brown', 300, 'Fiction');



/*Q19) View all data from Member and Books tables using SELECT*/

SELECT * FROM Member;

SELECT * FROM Books;

/*Q20) Drop Lib_Issue table*/
DROP TABLE Lib_Issue;

/*Q21) Create Issue table again with constraints*/
CREATE TABLE Issue (
    Lib_Issue_Id INT PRIMARY KEY,
    Book_No INT,
    Member_Id INT,
    Issue_Date DATE,
    Return_Date DATE,

    FOREIGN KEY (Book_No)
    REFERENCES Books(Book_No),

    FOREIGN KEY (Member_Id)
    REFERENCES Member(Member_Id)
);

/*Q22) Insert the given records into Issue table*/
INSERT INTO Issue
(Lib_Issue_Id, Book_No, Member_Id, Issue_Date)
VALUES
(7001, 101, 1, '2024-12-10'),

(7002, 102, 2, '2024-12-25'),

(7003, 104, 1, '2025-01-15'),

(7004, 101, 1, '2025-02-04'),

(7005, 104, 2, '2025-03-15'),

(7006, 101, 3, '2025-04-18');


/*Q23) Insert an Issue record with Member_Id not existing in Member table*/
INSERT INTO Issue
VALUES
(7007, 101, 999, '2025-05-10', NULL);

/*Q24) Try deleting Member_Id = 1 from Member table*/
DELETE FROM Member
WHERE Member_Id = 1;

/*Q25) Update Return_Date for Issue_Id 7004 and 7005 to 15 days after Issue_Date*/

UPDATE Issue
SET Return_Date = DATEADD(DAY, 15, Issue_Date)
WHERE Lib_Issue_Id IN (7004, 7005);

/*Q26) Delete all Issue records where Member_Id = 1 and Issue_Date is before 2006-12-10*/

DELETE FROM Issue
WHERE Member_Id = 1
AND Issue_Date < '2006-12-10';


/*Q27) Delete all Books where Category is not Database or RDBMS*/

DELETE FROM Books
WHERE Category NOT IN ('Database', 'RDBMS');

/*Q28) Drop all three tables: Issue, Member, Books*/
DROP TABLE Issue;

DROP TABLE Member;

DROP TABLE Books;
