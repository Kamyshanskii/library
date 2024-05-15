--Контакты посетителей с сокрытым номером 
CREATE VIEW Contacts AS
SELECT
    FirstName,
    LastName,
    SUBSTRING(Phone, 8) AS MaskedPhone
FROM
    Borrowers;

--Вся техническая информация о книге
CREATE VIEW TechInfo AS
SELECT
    Books.*,
    Authors.FirstName || ' ' || Authors.LastName AS AuthorName,
    Publishers.Name AS PublisherName
FROM
    Books
JOIN
    Authors ON Books.AuthorID = Authors.AuthorID
JOIN
    Publishers ON Books.PublisherID = Publishers.PublisherID;

--Книга, автор, издатель
CREATE VIEW BooksAuthorsPublishers AS
SELECT
    Books.Title,
    Authors.FirstName || ' ' || Authors.LastName AS AuthorName,
    Publishers.Name AS PublisherName
FROM
    Books
JOIN
    Authors ON Books.AuthorID = Authors.AuthorID
JOIN
    Publishers ON Books.PublisherID = Publishers.PublisherID;
    
--Заемщики и количеством заимствованных книг:
CREATE VIEW BorrowerBookCounts AS
SELECT
    Borrowers.BorrowerID,
    Borrowers.FirstName,
    Borrowers.LastName,
    COUNT(BorrowTransactions.BookID) AS NumberOfBooksBorrowed
FROM
    Borrowers
LEFT JOIN
    BorrowTransactions ON Borrowers.BorrowerID = BorrowTransactions.BorrowerID
GROUP BY
    Borrowers.BorrowerID, Borrowers.FirstName, Borrowers.LastName;
    
CREATE VIEW PopularBooks AS
SELECT
    Books.Title,
    COUNT(BorrowTransactions.BookID) AS NumberOfBorrows
FROM
    Books
JOIN
    BorrowTransactions ON Books.BookID = BorrowTransactions.BookID
GROUP BY
    Books.Title
ORDER BY
    NumberOfBorrows DESC;
    
--Книги в наличии
CREATE VIEW AvailableBooks AS
SELECT
    title,
    quantity
FROM
    Books
WHERE
    Quantity > 0;
