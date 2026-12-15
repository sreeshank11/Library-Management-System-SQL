
USE LibraryManagement;

-- Insert Books
INSERT INTO Books
(title, author, category, total_copies, available_copies)
VALUES
('The Alchemist', 'Paulo Coelho', 'Fiction', 5, 4),
('Wings of Fire', 'A.P.J. Abdul Kalam', 'Biography', 4, 3),
('Atomic Habits', 'James Clear', 'Self Help', 6, 5),
('Clean Code', 'Robert C. Martin', 'Technology', 3, 2),
('Rich Dad Poor Dad', 'Robert Kiyosaki', 'Finance', 5, 5);

-- Insert Members
INSERT INTO Members
(member_name, email, phone)
VALUES
('Rahul', 'rahul@gmail.com', '9876543210'),
('Arjun', 'arjun@gmail.com', '9876543211'),
('Priya', 'priya@gmail.com', '9876543212'),
('Sneha', 'sneha@gmail.com', '9876543213');

-- Insert Borrow Records
INSERT INTO BorrowRecords
(book_id, member_id, borrow_date, due_date, return_date)
VALUES
(1, 1, '2026-12-01', '2026-12-10', NULL),
(2, 2, '2026-12-02', '2026-12-09', '2026-12-08'),
(3, 3, '2026-12-03', '2026-12-12', NULL),
(4, 4, '2026-12-04', '2026-12-11', '2026-12-13');

-- Insert Fines
INSERT INTO Fines
(borrow_id, fine_amount, payment_status)
VALUES
(4, 20.00, 'Pending');
