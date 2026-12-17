SELECT * FROM Books;
SELECT * FROM Customers;
SELECT * FROM Orders;

-- 1) Retrieve all books in the "Fiction" genre:
SELECT title , author , genre
from Books
where genre = 'Fiction';

-- 2) Find books published after the year 1950:
SELECT title , published_year 
FROM Books 
where published_year > 1950;

-- 3) List all customers from the Canada:
SELECT * FROM Customers
WHERE country = 'Canada';

-- 4) Show orders placed in November 2023:
SELECT * FROM Orders
WHERE order_date BETWEEN '2023-11-01' AND '2023-11-30';

SELECT * FROM Books;
SELECT * FROM Customers;
SELECT * FROM Orders;

-- 5) Retrieve the total stock of books available:
SELECT SUM(stock) AS total_stock
FROM Books;

-- 6) Find the details of the most expensive book:
SELECT * FROM Books
ORDER BY price DESC;

-- 7) Show all customers who ordered more than 1 quantity of a book:
SELECT * FROM Orders
WHERE quantity > 1
ORDER BY quantity;

-- 8) Retrieve all orders where the total amount exceeds $20:
SELECT * FROM Orders
WHERE total_amount > 20
ORDER BY total_amount;

-- 9) List all genres available in the Books table:
SELECT genre  FROM Books
GROUP BY genre;

-- 10) Find the book with the lowest stock:
SELECT * FROM Books
ORDER BY stock
LIMIT 1;

-- 11) Calculate the total revenue generated from all orders:
SELECT SUM(total_amount) AS total_revenue FROM Orders;

