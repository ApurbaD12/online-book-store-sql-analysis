-- =====================================================
-- Online Book Store – SQL Data Analysis (PostgreSQL)
-- Author: Apurba Dutta
-- =====================================================

-- =====================
-- 1. CREATE TABLES
-- =====================
DROP TABLE IF EXISTS Orders;
DROP TABLE IF EXISTS Customers;
DROP TABLE IF EXISTS Books;

CREATE TABLE Books (
    Book_ID        SERIAL PRIMARY KEY,
    Title          VARCHAR(100),
    Author         VARCHAR(100),
    Genre          VARCHAR(50),
    Published_Year INT,
    Price          NUMERIC(10, 2),
    Stock          INT
);

CREATE TABLE Customers (
    Customer_ID SERIAL PRIMARY KEY,
    Name        VARCHAR(100),
    Email       VARCHAR(100),
    Phone       VARCHAR(15),
    City        VARCHAR(50),
    Country     VARCHAR(150)
);

CREATE TABLE Orders (
    Order_ID     SERIAL PRIMARY KEY,
    Customer_ID  INT REFERENCES Customers(Customer_ID),
    Book_ID      INT REFERENCES Books(Book_ID),
    Order_Date   DATE,
    Quantity     INT,
    Total_Amount NUMERIC(10, 2)
);

-- =====================
-- 2. IMPORT DATA
-- NOTE: Change the file paths below to match your computer.
-- =====================
COPY Books(Book_ID, Title, Author, Genre, Published_Year, Price, Stock)
FROM 'File Path'
DELIMITER ',' CSV HEADER;

COPY Customers(Customer_ID, Name, Email, Phone, City, Country)
FROM 'File Path'
DELIMITER ',' CSV HEADER;

COPY Orders(Order_ID, Customer_ID, Book_ID, Order_Date, Quantity, Total_Amount)
FROM 'File Path'
DELIMITER ',' CSV HEADER;

-- Quick check
SELECT * FROM Books;
SELECT * FROM Customers;
SELECT * FROM Orders;

-- =====================
-- 3. BASIC QUERIES
-- =====================

-- 1) Retrieve all books in the "Fiction" genre
SELECT * FROM Books
WHERE Genre = 'Fiction';

-- 2) Find books published after the year 1950
SELECT * FROM Books
WHERE Published_Year > 1950;

-- 3) List all customers from Canada
SELECT * FROM Customers
WHERE Country = 'Canada';

-- 4) Show orders placed in November 2023
SELECT * FROM Orders
WHERE Order_Date BETWEEN '2023-11-01' AND '2023-11-30';

-- 5) Retrieve the total stock of books available
SELECT SUM(Stock) AS Total_Stock
FROM Books;

-- 6) Find the details of the most expensive book
SELECT * FROM Books
ORDER BY Price DESC
LIMIT 1;

-- 7) Show all orders where quantity is more than 1
SELECT * FROM Orders
WHERE Quantity > 1;

-- 8) Retrieve all orders where the total amount exceeds $20
SELECT * FROM Orders
WHERE Total_Amount > 20;

-- 9) List all genres available in the Books table
SELECT DISTINCT Genre
FROM Books;

-- 10) Find the book with the lowest stock
SELECT * FROM Books
ORDER BY Stock
LIMIT 1;

-- 11) Calculate the total revenue generated from all orders
SELECT SUM(Total_Amount) AS Revenue
FROM Orders;

-- =====================
-- 4. ADVANCED QUERIES
-- =====================

-- 1) Total number of books sold for each genre
SELECT B.Genre, SUM(O.Quantity) AS Total_Books_Sold
FROM Books B
JOIN Orders O ON B.Book_ID = O.Book_ID
GROUP BY B.Genre;

-- 2) Average price of books in the "Fantasy" genre
SELECT AVG(Price) AS Avg_Price
FROM Books
WHERE Genre = 'Fantasy';

-- 3) Customers who have placed at least 2 orders
SELECT O.Customer_ID, C.Name, COUNT(O.Order_ID) AS Order_Count
FROM Orders O
JOIN Customers C ON O.Customer_ID = C.Customer_ID
GROUP BY O.Customer_ID, C.Name
HAVING COUNT(O.Order_ID) >= 2;

-- 4) Most frequently ordered book
SELECT O.Book_ID, B.Title, COUNT(O.Order_ID) AS Order_Count
FROM Orders O
JOIN Books B ON B.Book_ID = O.Book_ID
GROUP BY O.Book_ID, B.Title
ORDER BY Order_Count DESC
LIMIT 1;

-- 5) Top 3 most expensive books of the "Fantasy" genre
SELECT * FROM Books
WHERE Genre = 'Fantasy'
ORDER BY Price DESC
LIMIT 3;

-- 6) Total quantity of books sold by each author
SELECT B.Author, SUM(O.Quantity) AS Total_Books_Sold
FROM Books B
JOIN Orders O ON B.Book_ID = O.Book_ID
GROUP BY B.Author;

-- 7) Cities where customers who spent over $30 are located
SELECT DISTINCT C.City, O.Total_Amount
FROM Customers C
JOIN Orders O ON C.Customer_ID = O.Customer_ID
WHERE O.Total_Amount > 30;

-- 8) Customer who spent the most on orders
SELECT C.Customer_ID, C.Name, SUM(O.Total_Amount) AS Spent_Amount
FROM Customers C
JOIN Orders O ON C.Customer_ID = O.Customer_ID
GROUP BY C.Customer_ID, C.Name
ORDER BY Spent_Amount DESC
LIMIT 1;

-- 9) Stock remaining after fulfilling all orders
SELECT
    B.Book_ID,
    B.Title,
    B.Stock,
    COALESCE(SUM(O.Quantity), 0) AS Ordered_Books,
    B.Stock - COALESCE(SUM(O.Quantity), 0) AS Remaining_Stock
FROM Books B
LEFT JOIN Orders O ON B.Book_ID = O.Book_ID
GROUP BY B.Book_ID
ORDER BY B.Book_ID;

-- ==================== THE END ====================
