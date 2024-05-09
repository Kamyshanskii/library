INSERT INTO Publishers (PublisherID, Name) VALUES
(1, 'Harper Collins'),
(2, 'Macmillan Publishers'),
(3, 'Penguin Random House'),
(4, 'Simon & Schuster'),
(5, 'Houghton Mifflin Harcourt');

INSERT INTO Authors (AuthorID, FirstName, LastName) VALUES
(1, 'J.R.R.', 'Tolkien'),
(2, 'Leo', 'Tolstoy'),
(3, 'Fyodor', 'Dostoyevsky'),
(4, 'Niccolò', 'Machiavelli'),
(5, 'Andrzej', 'Sapkowski'),
(6, 'Various', 'Autors'),
(7, 'Dmitry', 'Glukhovsky');

INSERT INTO Books (BookID, Title, ISBN, AuthorID, PublisherID, Quantity) VALUES
(1, 'The Lord of the Rings', '9780395082560', 1, 1, 5),
(2, 'War and Peace', '9780307271136', 2, 2, 3),
(3, 'Crime and Punishment', '9780446679654', 3, 3, 4),
(4, 'Anna Karenina', '9780486437965', 2, 2, 2),
(5, 'The Prince', '9780460870124', 4, 4, 1),
(6, 'The Witcher', '9780765377855', 5, 5, 5),
(7, 'The Bible', '9780194031921', 6, 1, 10),
(8, 'The Hobbit', '9780547928229', 1, 1, 3),
(9, 'Metro 2033', '9780380973370', 7, 5, 4);

INSERT INTO Borrowers (BorrowerID, FirstName, LastName, Email, Phone) VALUES
(1, 'John', 'Doe', 'john.doe@example.com', '555-123-4567'),
(2, 'Jane', 'Smith', 'jane.smith@example.com', '555-234-5678'),
(3, 'Michael', 'Jones', 'michael.jones@example.com', '555-345-6789'),
(4, 'Mary', 'Brown', 'mary.brown@example.com', '555-456-7890'),
(5, 'David', 'Wilson', 'david.wilson@example.com', '555-567-8901'),
(6, 'Sarah', 'Johnson', 'sarah.johnson@example.com', '555-678-9012'),
(7, 'Robert', 'Anderson', 'robert.anderson@example.com', '555-789-0123'),
(8, 'Linda', 'Thomas', 'linda.thomas@example.com', '555-890-1234'),
(9, 'William', 'Jackson', 'william.jackson@example.com', '555-901-2345'),
(10, 'Elizabeth', 'Harris', 'elizabeth.harris@example.com', '555-012-3456');

INSERT INTO BorrowTransactions (BookID, BorrowerID, BorrowDate, ReturnDate) VALUES
(1, 1, '2023-02-13', '2023-05-12'),
(7, 2, '2023-03-06', '2023-03-15'),
(3, 3, '2023-04-03', '2024-06-23'),
(2, 4, '2023-05-01', '2023-08-12'),
(5, 5, '2023-06-05', '2024-06-16'),
(7, 6, '2023-07-03', '2023-08-01'),
(3, 2, '2023-08-07', '2023-10-21'),
(1, 8, '2023-09-04', '2023-12-12'),
(8, 9, '2023-10-02', '2024-11-23'),
(7, 1, '2023-11-06', '2023-12-31');
