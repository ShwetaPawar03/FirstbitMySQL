-- Q1. List all books written by author 'Loni' with price less than 600.
SELECT *
FROM Book
WHERE Author = 'Loni' AND Price < 600;

-- Q2. Display issue details of books that are not returned yet.
SELECT *
FROM Lib_Issue
WHERE Return_Date IS NULL;

-- Q3. Update all blank return_date values to '2025-12-31' excluding issue IDs 7005 and 7006.
UPDATE Lib_Issue
SET Return_Date = '2025-12-31'
WHERE Return_Date IS NULL
AND Lib_Issue_Id NOT IN (7005, 7006);

-- Q4. Display issue details of books issued for more than 30 days.
SELECT *
FROM Lib_Issue
WHERE DATEDIFF(CURDATE(), Issue_Date) > 30;

-- Q5. List books priced between 500 and 750 belonging to Database category.
SELECT *
FROM Book
WHERE Price BETWEEN 500 AND 750
AND Category = 'Database';

-- Q6. List books belonging to categories Science, Database, Fiction or Management.
SELECT *
FROM Book
WHERE Category IN ('Science', 'Database', 'Fiction', 'Management');

-- Q7. List all members in descending order of penalty amount.
SELECT *
FROM Member
ORDER BY Penalty_Amount DESC;

-- Q8. Update book number 103 with cost = 300 and category = 'RDBMS'.
UPDATE Book
SET Cost = 300,
    Category = 'RDBMS'
WHERE Book_No = 103;

-- Q9. List all books sorted by category ascending and price descending.
SELECT *
FROM Book
ORDER BY Category ASC, Price DESC;

-- Q10. List all books whose name contains the word 'SQL'.
SELECT *
FROM Book
WHERE Book_Name LIKE '%SQL%';

-- Q11. Display issue ID, issue date, return date and number of days book was issued.
SELECT Lib_Issue_Id,
       Issue_Date,
       Return_Date,
       DATEDIFF(
           COALESCE(Return_Date, CURDATE()),
           Issue_Date
       ) AS Total_Days
FROM Lib_Issue;

-- Q12. List member details ordered by joining date.
SELECT *
FROM Member
ORDER BY Join_Date ASC;

-- Q13. Count total books issued to member ID 1.
SELECT COUNT(*) AS Total_Books_Issued
FROM Lib_Issue
WHERE Member_Id = 1;

-- Q14. Display total penalty due for all members.
SELECT SUM(Penalty_Amount) AS Total_Penalty
FROM Member;

-- Q15. Display total number of members.
SELECT COUNT(*) AS Total_Members
FROM Member;

-- Q16. Display total number of books issued.
SELECT COUNT(*) AS Total_Books_Issued
FROM Lib_Issue;

-- Q17. Display average membership fees paid by all members.
SELECT AVG(Membership_Fee) AS Average_Membership_Fee
FROM Member;

-- Q18. Display each category and number of books in that category.
SELECT Category,
       COUNT(*) AS Total_Books
FROM Book
GROUP BY Category;

-- Q19. Display book number and number of times each book is issued, sorted by count descending.
SELECT Book_No,
       COUNT(*) AS Issue_Count
FROM Lib_Issue
GROUP BY Book_No
ORDER BY Issue_Count DESC;

-- Q20. Display maximum, minimum, total and average penalty amount.
SELECT MAX(Penalty_Amount) AS Maximum_Penalty,
       MIN(Penalty_Amount) AS Minimum_Penalty,
       SUM(Penalty_Amount) AS Total_Penalty,
       AVG(Penalty_Amount) AS Average_Penalty
FROM Member;

-- Q21. Display member IDs who have issued more than 2 books.
SELECT Member_Id,
       COUNT(DISTINCT Book_No) AS Total_Books
FROM Lib_Issue
GROUP BY Member_Id
HAVING COUNT(DISTINCT Book_No) > 2;

-- Q22. Display member ID, book number and number of times the same book was issued by that member.
SELECT Member_Id,
       Book_No,
       COUNT(*) AS Issue_Count
FROM Lib_Issue
GROUP BY Member_Id, Book_No;

-- Q23. Display month-wise count of books issued, sorted by count descending.
SELECT MONTHNAME(Issue_Date) AS Issue_Month,
       COUNT(*) AS Total_Issued
FROM Lib_Issue
GROUP BY MONTH(Issue_Date), MONTHNAME(Issue_Date)
ORDER BY Total_Issued DESC;

-- Q24. List book numbers of books that have never been issued.
SELECT Book_No
FROM Book
WHERE Book_No NOT IN (
    SELECT Book_No
    FROM Lib_Issue
);

-- Q25. List member IDs who exist in Member table and have issued at least one book.
SELECT Member_Id
FROM Member
WHERE Member_Id IN (
    SELECT DISTINCT Member_Id
    FROM Lib_Issue
);

-- Q26. Display member ID with highest and lowest number of books issued.
SELECT Member_Id,
       COUNT(DISTINCT Book_No) AS Total_Books
FROM Lib_Issue
GROUP BY Member_Id
HAVING COUNT(DISTINCT Book_No) = (
    SELECT MAX(Book_Count)
    FROM (
        SELECT COUNT(DISTINCT Book_No) AS Book_Count
        FROM Lib_Issue
        GROUP BY Member_Id
    ) AS T
)
OR COUNT(DISTINCT Book_No) = (
    SELECT MIN(Book_Count)
    FROM (
        SELECT COUNT(DISTINCT Book_No) AS Book_Count
        FROM Lib_Issue
        GROUP BY Member_Id
    ) AS T
);

-- Q27. List issue details for books issued in December or July.
SELECT *
FROM Lib_Issue
WHERE MONTH(Issue_Date) IN (12, 7);

-- Q28. Display Book_No, Book_Name and Issue_Date for books issued in December and belonging to Database category.
SELECT B.Book_No,
       B.Book_Name,
       L.Issue_Date
FROM Book B
INNER JOIN Lib_Issue L
ON B.Book_No = L.Book_No
WHERE MONTH(L.Issue_Date) = 12
AND B.Category = 'Database';

-- Q29. Display Member_Id, Member_Name and Max_Books_Allowed sorted descending.
SELECT Member_Id,
       Member_Name,
       Max_Books_Allowed
FROM Member
ORDER BY Max_Books_Allowed DESC;

-- Q30. List Book_No, Book_Name, Issue_Date and Return_Date for books issued by member 'Richa Sharma'.
SELECT B.Book_No,
       B.Book_Name,
       L.Issue_Date,
       L.Return_Date
FROM Member M
INNER JOIN Lib_Issue L
ON M.Member_Id = L.Member_Id
INNER JOIN Book B
ON L.Book_No = B.Book_No
WHERE M.Member_Name = 'Richa Sharma';

-- Q31. List details of members who have issued books in Database category.
SELECT DISTINCT M.*
FROM Member M
INNER JOIN Lib_Issue L
ON M.Member_Id = L.Member_Id
INNER JOIN Book B
ON L.Book_No = B.Book_No
WHERE B.Category = 'Database';

-- Q32. List books having the highest price in each category.
SELECT *
FROM Book B
WHERE Price = (
    SELECT MAX(B2.Price)
    FROM Book B2
    WHERE B2.Category = B.Category
);

-- Q33. List issue details where issue_date is outside the membership period of that member.
SELECT L.*
FROM Lib_Issue L
INNER JOIN Member M
ON L.Member_Id = M.Member_Id
WHERE L.Issue_Date < M.Join_Date
   OR L.Issue_Date > M.Membership_End_Date;

-- Q34. List members who have not issued any book so far.
SELECT *
FROM Member M
WHERE NOT EXISTS (
    SELECT 1
    FROM Lib_Issue L
    WHERE L.Member_Id = M.Member_Id
);

-- Q35. List members who have issued the same book as issued by 'Garima Sen'.
SELECT DISTINCT M.*
FROM Member M
INNER JOIN Lib_Issue L
ON M.Member_Id = L.Member_Id
WHERE L.Book_No IN (
    SELECT L2.Book_No
    FROM Lib_Issue L2
    INNER JOIN Member M2
    ON L2.Member_Id = M2.Member_Id
    WHERE M2.Member_Name = 'Garima Sen'
)
AND M.Member_Name <> 'Garima Sen';

-- Q36. List book name and price of books not returned for more than 30 days.
SELECT B.Book_Name,
       B.Price
FROM Book B
INNER JOIN Lib_Issue L
ON B.Book_No = L.Book_No
WHERE L.Return_Date IS NULL
AND DATEDIFF(CURDATE(), L.Issue_Date) > 30;

-- Q37. List authors who have written more than one book.
SELECT Author,
       COUNT(*) AS Total_Books
FROM Book
GROUP BY Author
HAVING COUNT(*) > 1;

-- Q38. Display members who issued the maximum and minimum number of books.
SELECT M.Member_Id,
       M.Member_Name,
       COUNT(DISTINCT L.Book_No) AS Total_Books
FROM Member M
INNER JOIN Lib_Issue L
ON M.Member_Id = L.Member_Id
GROUP BY M.Member_Id, M.Member_Name
HAVING COUNT(DISTINCT L.Book_No) = (
    SELECT MAX(Book_Count)
    FROM (
        SELECT COUNT(DISTINCT Book_No) AS Book_Count
        FROM Lib_Issue
        GROUP BY Member_Id
    ) AS T
)
OR COUNT(DISTINCT L.Book_No) = (
    SELECT MIN(Book_Count)
    FROM (
        SELECT COUNT(DISTINCT Book_No) AS Book_Count
        FROM Lib_Issue
        GROUP BY Member_Id
    ) AS T
);

-- Q39. List details of top 3 highest priced books.
SELECT *
FROM Book
ORDER BY Price DESC
LIMIT 3;

-- Q40. Calculate total cost of books currently issued but not returned.
SELECT SUM(B.Cost) AS Total_Cost
FROM Book B
INNER JOIN Lib_Issue L
ON B.Book_No = L.Book_No
WHERE L.Return_Date IS NULL;

-- Q41. Display the book issued maximum number of times.
SELECT B.Book_No,
       B.Book_Name,
       COUNT(*) AS Issue_Count
FROM Book B
INNER JOIN Lib_Issue L
ON B.Book_No = L.Book_No
GROUP BY B.Book_No, B.Book_Name
HAVING COUNT(*) = (
    SELECT MAX(Issue_Count)
    FROM (
        SELECT COUNT(*) AS Issue_Count
        FROM Lib_Issue
        GROUP BY Book_No
    ) AS T
);

-- Q42. Count how many books are issued to Lifetime members.
SELECT COUNT(*) AS Total_Books_Issued
FROM Lib_Issue L
INNER JOIN Member M
ON L.Member_Id = M.Member_Id
WHERE M.Membership_Type = 'Lifetime';

-- Q43. Display each membership type and number of members in that type.
SELECT Membership_Type,
       COUNT(*) AS Total_Members
FROM Member
GROUP BY Membership_Type;

-- Q44. List first 5 members who joined the library.
SELECT *
FROM Member
ORDER BY Join_Date ASC
LIMIT 5;

-- Q45. List members with membership type who issued books during December.
SELECT DISTINCT M.Member_Id,
       M.Member_Name,
       M.Membership_Type
FROM Member M
INNER JOIN Lib_Issue L
ON M.Member_Id = L.Member_Id
WHERE MONTH(L.Issue_Date) = 12;

-- Q46. List members who have not returned books yet.
SELECT DISTINCT M.*
FROM Member M
INNER JOIN Lib_Issue L
ON M.Member_Id = L.Member_Id
WHERE L.Return_Date IS NULL;

-- Q47. List members who joined on the same date as 'Garima Sen'.
SELECT *
FROM Member
WHERE Join_Date = (
    SELECT Join_Date
    FROM Member
    WHERE Member_Name = 'Garima Sen'
);

-- Q48. List members who issued books written by author 'Loni' in December.
SELECT DISTINCT M.*
FROM Member M
INNER JOIN Lib_Issue L
ON M.Member_Id = L.Member_Id
INNER JOIN Book B
ON L.Book_No = B.Book_No
WHERE B.Author = 'Loni'
AND MONTH(L.Issue_Date) = 12;

-- Q49. List authors whose books are least issued by Lifetime members.
SELECT B.Author,
       COUNT(L.Book_No) AS Issue_Count
FROM Book B
INNER JOIN Lib_Issue L
ON B.Book_No = L.Book_No
INNER JOIN Member M
ON L.Member_Id = M.Member_Id
WHERE M.Membership_Type = 'Lifetime'
GROUP BY B.Author
HAVING COUNT(L.Book_No) = (
    SELECT MIN(Author_Count)
    FROM (
        SELECT COUNT(L2.Book_No) AS Author_Count
        FROM Book B2
        INNER JOIN Lib_Issue L2
        ON B2.Book_No = L2.Book_No
        INNER JOIN Member M2
        ON L2.Member_Id = M2.Member_Id
        WHERE M2.Membership_Type = 'Lifetime'
        GROUP BY B2.Author
    ) AS T
);

-- Q50. List members who issued books costing more than 300 and written by author 'Scott Urman'.
SELECT DISTINCT M.*
FROM Member M
INNER JOIN Lib_Issue L
ON M.Member_Id = L.Member_Id
INNER JOIN Book B
ON L.Book_No = B.Book_No
WHERE B.Cost > 300
AND B.Author = 'Scott Urman';

-- Q51. List Lifetime members who joined in 2006 and issued only one book.
SELECT M.*
FROM Member M
INNER JOIN Lib_Issue L
ON M.Member_Id = L.Member_Id
WHERE M.Membership_Type = 'Lifetime'
AND YEAR(M.Join_Date) = 2006
GROUP BY M.Member_Id
HAVING COUNT(DISTINCT L.Book_No) = 1;

-- Q52. Update penalty amount of member 'Garima Sen' to 100.
UPDATE Member
SET Penalty_Amount = 100
WHERE Member_Name = 'Garima Sen';