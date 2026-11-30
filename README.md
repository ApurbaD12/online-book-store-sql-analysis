# 📚 Online Book Store – SQL Data Analysis

A beginner-friendly SQL project that analyzes an online book store database using **PostgreSQL**. It covers table creation, CSV data import, and 20 business questions answered with SQL queries, from basic filtering to joins and aggregations.

## 🎯 Project Objective
Practice core SQL skills on a realistic dataset by answering business questions about books, customers, and orders.

## 🗂️ Dataset
| File | Description | Key Columns |
|------|-------------|-------------|
| `books.csv` | Book catalog | Book_ID, Title, Author, Genre, Published_Year, Price, Stock |
| `customers.csv` | Customer details | Customer_ID, Name, Email, Phone, City, Country |
| `orders.csv` | Order transactions | Order_ID, Customer_ID, Book_ID, Order_Date, Quantity, Total_Amount |

**Relationships:** `Orders.Customer_ID → Customers.Customer_ID` and `Orders.Book_ID → Books.Book_ID`

## 🛠️ Tools Used
- PostgreSQL
- pgAdmin (or any SQL client)
- Git & GitHub

## 📁 Project Structure
```
online-book-store-sql-analysis/
├── README.md
├── data/
│   ├── books.csv
│   ├── customers.csv
│   └── orders.csv
├── sql/
│   └── online_book_store_queries.sql
└── docs/
    └── sql_query_online_book_store.pdf
```

## ▶️ How to Run
1. Install PostgreSQL and open pgAdmin.
2. Create a new database (e.g., `online_book_store`).
3. Open `sql/online_book_store_queries.sql` in the Query Tool.
4. Update the CSV file paths in the `COPY` commands to match your computer.
5. Run the script section by section.

## ❓ Questions Answered
**Basic**
1. Retrieve all books in the Fiction genre
2. Find books published after 1950
3. List all customers from Canada
4. Show orders placed in November 2023
5. Total stock of books available
6. Most expensive book
7. Orders with quantity greater than 1
8. Orders with total amount above $20
9. List all genres
10. Book with the lowest stock
11. Total revenue from all orders

**Advanced**
1. Total books sold per genre
2. Average price of Fantasy books
3. Customers with at least 2 orders
4. Most frequently ordered book
5. Top 3 most expensive Fantasy books
6. Total quantity sold by each author
7. Cities of customers who spent over $30
8. Customer who spent the most
9. Remaining stock after fulfilling all orders

## 💡 SQL Concepts Practiced
`SELECT` · `WHERE` · `ORDER BY` · `LIMIT` · `DISTINCT` · `GROUP BY` · `HAVING` · `JOIN` · `LEFT JOIN` · `SUM` · `AVG` · `COUNT` · `COALESCE`

## 👤 Author
**Apurba Dutta** – Aspiring Data Analyst
Skills: SQL, Python, Power BI, Excel
🔗 LinkedIn: www.linkedin.com/in/apurba-dutta-000779369
