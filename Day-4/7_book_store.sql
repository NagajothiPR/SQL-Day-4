-- 1. Sales by Genre
SELECT g.genre_name, SUM(s.quantity * s.unit_price) AS total_sales
FROM sales s
JOIN books b ON s.book_id = b.book_id
JOIN genres g ON b.genre_id = g.genre_id
GROUP BY g.genre_name;

-- 2. Top-selling Author
SELECT a.author_id, a.name, SUM(s.quantity) AS total_sold
FROM sales s
JOIN books b ON s.book_id = b.book_id
JOIN authors a ON b.author_id = a.author_id
GROUP BY a.author_id, a.name
ORDER BY total_sold DESC
LIMIT 1;

-- 3. Combine sales from physical & online store
SELECT * FROM sales_physical
UNION ALL
SELECT * FROM sales_online;

-- 4. Identify Discount Category
SELECT book_id, 
       CASE 
         WHEN discount > 0.30 THEN 'Heavy Discount'
         WHEN discount > 0 THEN 'Discounted'
         ELSE 'No Discount'
       END AS discount_category
FROM books;

-- 5. Customers who bought books from both Fiction and Non-fiction (INTERSECT)
SELECT customer_id FROM sales s 
JOIN books b ON s.book_id = b.book_id
WHERE b.genre_id = 1  -- Fiction
INTERSECT
SELECT customer_id FROM sales s 
JOIN books b ON s.book_id = b.book_id
WHERE b.genre_id = 2; -- Non-fiction
