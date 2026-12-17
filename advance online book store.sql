SELECT * FROM Books;
SELECT * FROM Customers;
SELECT * FROM Orders;

-- 1) Retrieve the total number of books sold for each genre:
SELECT b.genre , SUM(o.quantity) AS total_number
FROM Books b
JOIN 
Orders o
ON b.book_id = o.book_id
GROUP BY genre
ORDER BY total_number DESC;

-- 2) Find the average price of books in the "Fantasy" genre:
SELECT AVG(price) AS AVG_PRICE
FROM Books
WHERE genre = 'Fantasy';

-- 3) List customers who have placed at least 2 orders:
SELECT c.name , o.customer_id, c.city , o.quantity AS ORDER_PLACE
FROM Customers c
JOIN  Orders o
ON c.customer_id = o.customer_id
WHERE quantity >=2
ORDER BY ORDER_PLACE;

-- 4) Find the most frequently ordered book:
SELECT o.Book_id, b.title, COUNT(o.quantity) AS ORDER_COUNT
FROM orders o
JOIN books b ON o.book_id=b.book_id
GROUP BY o.book_id, b.title
ORDER BY ORDER_COUNT DESC LIMIT 1;

-- 5) Show the top 3 most expensive books of 'Fantasy' Genre :
SELECT  title , author , genre , price 
FROM Books
WHERE genre = 'Fantasy' 
ORDER BY price DESC LIMIT 3;

-- 6) Retrieve the total quantity of books sold by each author:
SELECT b.title , b.author ,SUM(o.quantity) AS TOTAL_QUANTITY
FROM Books b
JOIN Orders o
ON b.book_id = o.book_id
GROUP BY b.title , b.author 
ORDER BY TOTAL_QUANTITY DESC;

SELECT b.author, SUM(o.quantity) AS Total_Books_Sold
FROM orders o
JOIN books b ON o.book_id=b.book_id
GROUP BY b.Author;


-- 7) List the cities where customers who spent over $30 are located:
SELECT   city , total_amount
FROM orders o
JOIN customers c 
ON c.customer_id = o.customer_id 
WHere o.total_amount >30 ;

-- 8) Find the customer who spent the most on orders:
SELECT c.customer_id ,c.name , SUM(o.total_amount) AS total_spend
FROM Orders o
JOIN Customers c
ON o.customer_id = c.customer_id
GROUP by c.customer_id 
ORDER BY total_spend DESC;

--9) Calculate the stock remaining after fulfilling all orders:
SELECT b.book_id, b.title, b.stock, COALESCE(SUM(o.quantity),0) AS Order_quantity,  
	b.stock- COALESCE(SUM(o.quantity),0) AS Remaining_Quantity
FROM books b
LEFT JOIN orders o ON b.book_id=o.book_id
GROUP BY b.book_id ORDER BY b.book_id;














