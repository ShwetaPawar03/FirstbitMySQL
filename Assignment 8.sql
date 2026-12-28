-- Q1) Create a new user named library_staff.

CREATE USER 'library_staff'@'localhost'
IDENTIFIED BY 'staff123';


-- Q2) Display all users from MySQL system.

SELECT User, Host
FROM mysql.user;


-- Q3) Grant SELECT permission on Books table to library_staff.

GRANT SELECT
ON LibraryDB.Books
TO 'library_staff'@'localhost';


-- Q4) Grant INSERT permission on Issue table to library_staff.

GRANT INSERT
ON LibraryDB.Issue
TO 'library_staff'@'localhost';


-- Q5) Grant UPDATE permission only on Return_Date column.

GRANT UPDATE (Return_Date)
ON LibraryDB.Issue
TO 'library_staff'@'localhost';


-- Q6) Display privileges assigned to library_staff.

SHOW GRANTS FOR 'library_staff'@'localhost';


-- Q7) Ensure DELETE permission is not granted to library_staff.

-- No DELETE permission is granted in the above commands.
-- Therefore, no DELETE grant is required.


-- Q8) Create librarian_admin and grant ALL privileges
-- on Member and Issue tables.

CREATE USER 'librarian_admin'@'localhost'
IDENTIFIED BY 'admin123';

GRANT ALL PRIVILEGES
ON LibraryDB.Member
TO 'librarian_admin'@'localhost';

GRANT ALL PRIVILEGES
ON LibraryDB.Issue
TO 'librarian_admin'@'localhost';


-- Q9) Display all privileges given to librarian_admin.

SHOW GRANTS FOR 'librarian_admin'@'localhost';


-- Q10) Revoke UPDATE permission on Cost column of Books table.

REVOKE UPDATE (Cost)
ON LibraryDB.Books
FROM 'librarian_admin'@'localhost';


-- Q11) Verify UPDATE privileges of librarian_admin.

SHOW GRANTS FOR 'librarian_admin'@'localhost';


-- Q12) Grant UPDATE permission on Penalty_Amount column.

GRANT UPDATE (Penalty_Amount)
ON LibraryDB.Member
TO 'library_staff'@'localhost';


-- Q13) Display updated privileges of library_staff.

SHOW GRANTS FOR 'library_staff'@'localhost';


-- Q14) Revoke all permissions from library_staff.

REVOKE ALL PRIVILEGES
ON LibraryDB.Books
FROM 'library_staff'@'localhost';

REVOKE ALL PRIVILEGES
ON LibraryDB.Issue
FROM 'library_staff'@'localhost';

REVOKE ALL PRIVILEGES
ON LibraryDB.Member
FROM 'library_staff'@'localhost';


-- Q15) Confirm that privileges are removed.

SHOW GRANTS FOR 'library_staff'@'localhost';


-- Q16) Drop the library_staff user completely.

DROP USER 'library_staff'@'localhost';