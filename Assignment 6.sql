-- Q1) Create a view Book_List from Books table.

CREATE VIEW Book_List AS
SELECT Book_No, Book_Name, Author_Name, Cost, Category
FROM Books;


-- Q2) Display all records from Book_List view.

SELECT *
FROM Book_List;


-- Q3) Create a view Issued_Books for currently issued books.

CREATE VIEW Issued_Books AS
SELECT Lib_Issue_Id, Book_No, Member_Id, Issue_Date
FROM Issue
WHERE Return_Date IS NULL;


-- Q4) Display all records from Issued_Books view.

SELECT *
FROM Issued_Books;


-- Q5) Create a view Member_Penalty for members having penalty greater than 0.

CREATE VIEW Member_Penalty AS
SELECT Member_Id, Member_Name, Penalty_Amount
FROM Member
WHERE Penalty_Amount > 0;


-- Q6) Display all records from Member_Penalty view.

SELECT *
FROM Member_Penalty;


-- Q7) Update the Penalty_Amount of a member using Member_Penalty view.

UPDATE Member_Penalty
SET Penalty_Amount = 100
WHERE Member_Id = 1;


-- Q8) Create a view Book_Issue_Details by joining Books, Member and Issue tables.

CREATE VIEW Book_Issue_Details AS
SELECT Books.Book_Name,
       Member.Member_Name,
       Issue.Issue_Date,
       Issue.Return_Date
FROM Books
INNER JOIN Issue
ON Books.Book_No = Issue.Book_No
INNER JOIN Member
ON Issue.Member_Id = Member.Member_Id;


-- Q9) Display Book_Name, Member_Name and Issue_Date from Book_Issue_Details view.

SELECT Book_Name,
       Member_Name,
       Issue_Date
FROM Book_Issue_Details;


-- Q10) Drop the view Issued_Books.

DROP VIEW Issued_Books;


-- Q11) Drop the view Member_Penalty.

DROP VIEW Member_Penalty;


-- Q12) Drop the view Book_Issue_Details.

DROP VIEW Book_Issue_Details;