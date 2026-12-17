# Online Bookstore Data Analysis using SQL

## Project Overview
This project explores an online bookstore database using PostgreSQL. It uses three related tables—Books, Customers, and Orders—to practise SQL querying and answer business questions about books, customers, orders, sales, and inventory.

The repository includes SQL scripts for creating and loading the database, basic SQL analysis, and more advanced analysis using joins and aggregate functions.

## Dataset
The project includes three CSV files:

| File | Records | Description |
|---|---:|---|
| `Books.csv` | 500 | Book details such as title, author, genre, publication year, price, and stock |
| `Customers.csv` | 500 | Customer details such as name, email, phone, city, and country |
| `Orders.csv` | 500 | Order details including customer, book, order date, quantity, and total amount |

## Database Schema
The database contains three tables:

- **Books**: `Book_ID` (primary key), `Title`, `Author`, `Genre`, `Published_Year`, `Price`, `Stock`
- **Customers**: `Customer_ID` (primary key), `Name`, `Email`, `Phone`, `City`, `Country`
- **Orders**: `Order_ID` (primary key), `Customer_ID` (foreign key), `Book_ID` (foreign key), `Order_Date`, `Quantity`, `Total_Amount`

`Orders.Customer_ID` references `Customers.Customer_ID`, and `Orders.Book_ID` references `Books.Book_ID`.

## Tools Used
- PostgreSQL
- pgAdmin 4
- SQL

## Repository Files
- `create tables of online book store.sql` – creates the Books, Customers, and Orders tables and contains CSV import statements.
- `simple online book store.sql` – basic filtering, sorting, grouping, and summary queries.
- `advance online book store.sql` – analysis queries using joins, aggregate functions, grouping, and sub-selection of top results.
- `Books.csv` – book dataset.
- `Customers.csv` – customer dataset.
- `Orders.csv` – order dataset.

## SQL Concepts Practised
- `CREATE TABLE` and primary/foreign key constraints
- `SELECT`, `WHERE`, `ORDER BY`, and `LIMIT`
- `GROUP BY` and aggregate functions such as `SUM`, `AVG`, and `COUNT`
- `JOIN` operations
- `BETWEEN` and filtering conditions
- `COALESCE` with `LEFT JOIN`
- Sales, customer, genre, and inventory analysis

## Business Questions Explored
- Which genres have the highest quantity of books sold?
- What is the average price of books in the Fantasy genre?
- Which books are ordered most frequently?
- What are the top-priced Fantasy books?
- How many books has each author sold?
- Which customers or orders have higher purchase quantities or spending?
- What is the remaining stock after accounting for ordered quantities?
- What is the total revenue from orders?

## How to Run the Project
1. Install PostgreSQL and open pgAdmin 4.
2. Create a database, for example `online_bookstore`.
3. Open `create tables of online book store.sql` in the Query Tool and execute the table creation statements.
4. Import the three CSV files into their matching tables. The `COPY` commands in the script use example Windows paths (`C:\Books.csv`, `C:\Customers.csv`, and `C:\Orders.csv`); update these paths to the actual locations on your computer. Alternatively, use pgAdmin's Import/Export tool for each table.
5. Run `simple online book store.sql` for basic queries.
6. Run `advance online book store.sql` for join and aggregate analysis.

Run the table creation and data import steps before running the analysis scripts.

## Notes
- This is a SQL learning and data analysis project based on the supplied CSV datasets.
- The SQL scripts are provided as project work and may need small adjustments for your local PostgreSQL setup, especially the CSV file paths.
- Review query conditions against the business question before using the results in a report. For example, counting customers with at least two separate orders requires grouping by customer and using `HAVING COUNT(*) >= 2`; filtering `Orders.Quantity >= 2` instead identifies orders containing at least two books.

## Author
Adarsh Balaso Khatangale
