-- MySQL Experiment 12
-- Database: library_lab

USE library_lab;

-- Task 1: Book lookup using session variables
SET @book_id = 1;

SELECT title, price, stock
INTO @book_title, @book_price, @book_stock
FROM books
WHERE book_id = @book_id;

SELECT @book_id, @book_title, @book_price, @book_stock;

-- Task 2: Stored procedure for book lookup
CALL e12_book_lookup(1);
CALL e12_book_lookup(999);

-- Task 3: Verify book count and stock
SELECT COUNT(*) AS total_titles,
       SUM(stock) AS total_copies
FROM books;
