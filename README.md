Library Management System (SQL)

A database management project developed using MySQL to manage library books, members, borrowing records and fines.

Features

- Manage book details.
- Register library members.
- Track book borrowing and returns.
- Search books by category.
- Identify overdue books.
- Calculate pending fines.
- Generate borrowing reports.

Technologies Used

- MySQL
- SQL
- Relational Database Management System (RDBMS)

Database Tables

1. Books – Stores book details and availability.
2. Members – Stores library member information.
3. BorrowRecords – Maintains book borrowing and return details.
4. Fines – Tracks overdue fines and payment status.

SQL Concepts Applied

- CREATE DATABASE and CREATE TABLE
- INSERT, SELECT and WHERE
- UPDATE and DELETE
- PRIMARY KEY and FOREIGN KEY
- Constraints
- INNER JOIN and LEFT JOIN
- GROUP BY and ORDER BY
- Aggregate functions (COUNT, SUM)
- Date functions

Project Structure

Library-Management-System-SQL/
│
├── 01_create_database.sql
├── 02_insert_data.sql
├── 03_library_queries.sql
└── README.md

How to Run

1. Install MySQL Server and MySQL Workbench.
2. Open MySQL Workbench and connect to your database.
3. Execute "01_create_database.sql".
4. Execute "02_insert_data.sql".
5. Execute "03_library_queries.sql".
6. View the query results.

Sample Operations

- View all available books.
- Find currently borrowed books.
- Identify overdue books.
- Count books borrowed by each member.
- Calculate total pending fines.

Author

sreeshank jeggari 
