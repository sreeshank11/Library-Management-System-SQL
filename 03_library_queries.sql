
USE LibraryManagement;

-- 1. Display all books
SELECT * FROM Books;

-- 2. Display books that are available
SELECT title, author, available_copies
FROM Books
WHERE available_copies > 0;

-- 3. Search books by category
SELECT *
FROM Books
WHERE category = 'Technology';

-- 4. Display all library members
SELECT * FROM Members;

-- 5. Display borrowing details with member and book names
SELECT
    BR.borrow_id,
    M.member_name,
    B.title,
    BR.borrow_date,
    BR.due_date,
    BR.return_date
FROM BorrowRecords BR
JOIN Members M ON BR.member_id = M.member_id
JOIN Books B ON BR.book_id = B.book_id;

-- 6. Display currently borrowed books
SELECT
    M.member_name,
    B.title,
    BR.borrow_date,
    BR.due_date
FROM BorrowRecords BR
JOIN Members M ON BR.member_id = M.member_id
JOIN Books B ON BR.book_id = B.book_id
WHERE BR.return_date IS NULL;

-- 7. Find overdue books
SELECT
    M.member_name,
    B.title,
    BR.due_date
FROM BorrowRecords BR
JOIN Members M ON BR.member_id = M.member_id
JOIN Books B ON BR.book_id = B.book_id
WHERE BR.return_date IS NULL
AND BR.due_date < CURRENT_DATE;

-- 8. Count books borrowed by each member
SELECT
    M.member_name,
    COUNT(BR.borrow_id) AS total_borrowed
FROM Members M
LEFT JOIN BorrowRecords BR
ON M.member_id = BR.member_id
GROUP BY M.member_id, M.member_name;

-- 9. Find the most borrowed books
SELECT
    B.title,
    COUNT(BR.borrow_id) AS borrow_count
FROM Books B
LEFT JOIN BorrowRecords BR
ON B.book_id = BR.book_id
GROUP BY B.book_id, B.title
ORDER BY borrow_count DESC;

-- 10. Display pending fines
SELECT
    M.member_name,
    B.title,
    F.fine_amount,
    F.payment_status
FROM Fines F
JOIN BorrowRecords BR ON F.borrow_id = BR.borrow_id
JOIN Members M ON BR.member_id = M.member_id
JOIN Books B ON BR.book_id = B.book_id
WHERE F.payment_status = 'Pending';

-- 11. Calculate total pending fines
SELECT SUM(fine_amount) AS total_pending_fines
FROM Fines
WHERE payment_status = 'Pending';

-- 12. Count total books in the library
SELECT SUM(total_copies) AS total_library_books
FROM Books;
