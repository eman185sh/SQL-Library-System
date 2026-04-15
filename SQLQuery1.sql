CREATE DATABASE LibraryDB;
USE LibraryDB;

CREATE TABLE Categories (
    ID INT PRIMARY KEY IDENTITY(1,1),
    Name NVARCHAR(100),
    Description NVARCHAR(MAX)
);

CREATE TABLE Books (
    ID INT PRIMARY KEY IDENTITY(1,1),
    Title NVARCHAR(200),
    Author NVARCHAR(100),
    Genre NVARCHAR(50),
    PublicationYear INT,
    AvailabilityStatus NVARCHAR(50),
    CategoryID INT FOREIGN KEY REFERENCES Categories(ID)
);

CREATE TABLE Members (
    ID INT PRIMARY KEY IDENTITY(1,1),
    Name NVARCHAR(100),
    ContactInfo NVARCHAR(100),
    MembershipType NVARCHAR(50),
    RegistrationDate DATE
);

CREATE TABLE MemberBook (
    ID INT PRIMARY KEY IDENTITY(1,1),
    MemberID INT FOREIGN KEY REFERENCES Members(ID),
    BookID INT FOREIGN KEY REFERENCES Books(ID),
    BorrowingDate DATE,
    DueDate DATE,
    ReturnDate DATE
);

CREATE TABLE LibraryStaff (
    ID INT PRIMARY KEY IDENTITY(1,1),
    Name NVARCHAR(100),
    ContactInfo NVARCHAR(100),
    AssignedSection NVARCHAR(100),
    EmploymentDate DATE
);

CREATE TABLE Reservations (
    ID INT PRIMARY KEY IDENTITY(1,1),
    MemberID INT FOREIGN KEY REFERENCES Members(ID),
    BookID INT FOREIGN KEY REFERENCES Books(ID),
    ReservationDate DATE,
    Status NVARCHAR(50)
);

CREATE TABLE FinancialFines (
    ID INT PRIMARY KEY IDENTITY(1,1),
    MemberID INT FOREIGN KEY REFERENCES Members(ID),
    Amount DECIMAL(10, 2),
    PaymentStatus NVARCHAR(50)
);

--inserting data to the tables

INSERT INTO Categories (Name, Description) VALUES 
('Technology', 'Books about IT'), 
('Fiction', 'Stories'), 
('Science', 'Physics and Bio'), 
('History', 'World History'), 
('Science Fiction', 'Futuristic and space stories');

INSERT INTO Books (Title, Author, Genre, PublicationYear, AvailabilityStatus, CategoryID) VALUES 
('Database Fundamentals', 'John Smith', 'Tech', 2020, 'Available', 1),
('SQL for Beginners', 'Alice Doe', 'Tech', 2021, 'Available', 1),
('C# Programming', 'Bob Wilson', 'Tech', 2022, 'Available', 1),
('The Great Gatsby', 'F. Scott', 'Classic', 1925, 'Available', 2),
('Dune', 'Frank Herbert', 'Sci-Fi', 1965, 'Available', 5);

INSERT INTO Members (Name, ContactInfo, MembershipType, RegistrationDate) VALUES 
('Sami', '0790000000', 'Student', '2025-01-01'),
('Laila', '0780000000', 'Teacher', '2024-05-01'),
('Zaid', '0770000000', 'Visitor', '2025-01-01'),
('Noor', '0750000000', 'Student', '2024-01-15'),
('Rami', '0740000000', 'Teacher', '2024-02-20');

INSERT INTO MemberBook (MemberID, BookID, BorrowingDate, DueDate, ReturnDate) VALUES 
(1, 1, '2024-01-05', '2024-01-15', '2024-01-16'),
(2, 2, '2024-01-02', '2024-01-12', NULL),
(4, 3, '2024-01-03', '2024-01-13', '2024-01-10'),
(1, 2, '2024-02-01', '2024-02-10', '2024-02-11'),
(3, 1, '2024-03-01', '2024-03-10', '2024-03-10');

INSERT INTO LibraryStaff (Name, ContactInfo, AssignedSection, EmploymentDate) VALUES 
('Ahmed', '111', 'Main Hall', '2020-01-01'), 
('Sara', '222', 'Tech Section', '2021-02-01'), 
('Omar', '333', 'Archive', '2019-05-10'), 
('Mona', '444', 'Reception', '2022-08-15'), 
('Khalid', '555', 'Science', '2023-01-01');

INSERT INTO Reservations (MemberID, BookID, ReservationDate, Status) VALUES 
(1, 3, '2025-04-01', 'Pending'), 
(2, 1, '2025-04-02', 'Completed'), 
(3, 5, '2025-04-03', 'Cancelled'), 
(4, 4, '2025-04-04', 'Pending'), 
(5, 2, '2025-04-05', 'Completed');

-- select members registered on a specific date
SELECT * FROM Members WHERE RegistrationDate = '2025-01-01';

-- select details of a specific book title
SELECT * FROM Books WHERE Title = 'Database Fundamentals';

--adding column 
ALTER TABLE Members ADD Email NVARCHAR(100);
select * from Members;

ALTER TABLE Members drop column Email ;


INSERT INTO Members (Name, ContactInfo, MembershipType, RegistrationDate, Email)
VALUES ('Omar', '9876543210', 'Student', '2024-06-05', 'Omar@gmail.com');

-- select all members who made reservations
SELECT DISTINCT M.* FROM Members M
JOIN Reservations R ON M.ID = R.MemberID;

-- select members who borrowed sql for beginners
SELECT M.Name FROM Members M
JOIN MemberBook MB ON M.ID = MB.MemberID
JOIN Books B ON MB.BookID = B.ID
WHERE B.Title = 'SQL for Beginners';

-- select members who borrowed and returned c# programming
SELECT M.Name FROM Members M
JOIN MemberBook MB ON M.ID = MB.MemberID
JOIN Books B ON MB.BookID = B.ID
WHERE B.Title = 'C# Programming' AND MB.ReturnDate IS NOT NULL;

-- select members who returned books late
SELECT M.Name FROM Members M
JOIN MemberBook MB ON M.ID = MB.MemberID
WHERE MB.ReturnDate > MB.DueDate;

-- select books borrowed more than 3 times
SELECT B.Title, COUNT(MB.ID) AS BorrowCount FROM Books B
JOIN MemberBook MB ON B.ID = MB.BookID
GROUP BY B.Title
HAVING COUNT(MB.ID) > 3;

-- select members who borrowed in a specific date range
SELECT M.Name FROM Members M
JOIN MemberBook MB ON M.ID = MB.MemberID
WHERE MB.BorrowingDate BETWEEN '2024-01-01' AND '2024-01-10';

-- select total count of books
SELECT COUNT(*) AS TotalBooks FROM Books;

-- select members who have not returned books
SELECT M.Name FROM Members M
JOIN MemberBook MB ON M.ID = MB.MemberID
WHERE MB.ReturnDate IS NULL;

-- select members who borrowed science fiction books
SELECT M.Name FROM Members M
JOIN MemberBook MB ON M.ID = MB.MemberID
JOIN Books B ON MB.BookID = B.ID
JOIN Categories C ON B.CategoryID = C.ID
WHERE C.Name = 'Science Fiction';


DROP TABLE IF EXISTS FinancialFines;
DROP TABLE IF EXISTS Reservations;
DROP TABLE IF EXISTS MemberBook;
DROP TABLE IF EXISTS LibraryStaff;
DROP TABLE IF EXISTS Books;
DROP TABLE IF EXISTS Members;
DROP TABLE IF EXISTS Categories;