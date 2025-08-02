-- 1. Most Borrowed Books
SELECT b.title, COUNT(*) AS borrow_count
FROM loans l
JOIN books b ON l.book_id = b.book_id
GROUP BY b.title
ORDER BY borrow_count DESC
LIMIT 5;

-- 2. Members with Overdue Books (Correlated Subquery)
SELECT m.member_id, m.name
FROM members m
WHERE EXISTS (
  SELECT 1 FROM loans l
  WHERE l.member_id = m.member_id AND l.return_date IS NULL AND l.due_date < CURDATE()
);

-- 3. Total Fine Paid Per Member
SELECT m.name, SUM(f.amount) AS total_fine
FROM fines f
JOIN members m ON f.member_id = m.member_id
GROUP BY m.name;

-- 4. Fiction vs Non-Fiction Borrow Rate (Using CASE)
SELECT 
  SUM(CASE WHEN g.genre_name = 'Fiction' THEN 1 ELSE 0 END) AS fiction_count,
  SUM(CASE WHEN g.genre_name = 'Non-Fiction' THEN 1 ELSE 0 END) AS nonfiction_count
FROM loans l
JOIN books b ON l.book_id = b.book_id
JOIN genres g ON b.genre_id = g.genre_id;

-- 5. UNION: All active and archived books
SELECT * FROM books
UNION
SELECT * FROM archived_books;
