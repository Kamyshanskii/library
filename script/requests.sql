--Нахождение автора по названию:
SELECT
    FirstName,
    LastName
FROM
    Authors
WHERE
    AuthorID IN (
        SELECT
            AuthorID
        FROM
            Books
        WHERE
            Title = 'The Lord of the Rings'
    );
    
--Последняя взятая книга:
SELECT
    Title
FROM
    Books
WHERE
    BookID IN (
        SELECT
            BookID
        FROM
            BorrowTransactions
        ORDER BY
            BorrowDate DESC
        LIMIT 1
    );
    
--сколько раз брали какую книгу:
SELECT
    Title,
    COUNT(*) AS NumberOfTimesBorrowed
FROM
    Books
INNER JOIN
    BorrowTransactions ON Books.BookID = BorrowTransactions.BookID
GROUP BY
    Title
ORDER BY
    NumberOfTimesBorrowed DESC;
    
-- самое популярное издательство 
SELECT
    P.Name,
    COUNT(B.BookID) AS NumberOfBooksBorrowed
FROM
    Publishers AS P
INNER JOIN
    Books AS B ON P.PublisherID = B.PublisherID
INNER JOIN
    BorrowTransactions AS BT ON B.BookID = BT.BookID
GROUP BY
    P.PublisherID, P.Name
ORDER BY
    NumberOfBooksBorrowed DESC
LIMIT 1;

--Ни разу не бравшие книги пользователи:
SELECT
    FirstName,
    LastName
FROM
    Borrowers
EXCEPT
SELECT
    FirstName,
    LastName
FROM
    Borrowers
INNER JOIN
    BorrowTransactions ON Borrowers.BorrowerID = BorrowTransactions.BorrowerID;
    
--Первая взятая книга:
SELECT
    B.FirstName AS BorrowerFirstName,
    B.LastName AS BorrowerLastName,
    A.FirstName AS AuthorFirstName,
    A.LastName AS AuthorLastName,
    Book.Title AS BookTitle
FROM
    Borrowers AS B
INNER JOIN
    BorrowTransactions AS BT ON B.BorrowerID = BT.BorrowerID
INNER JOIN
    Books AS Book ON BT.BookID = Book.BookID
INNER JOIN
    Authors AS A ON Book.AuthorID = A.AuthorID
ORDER BY
    BT.BorrowDate ASC
LIMIT 1;

--Сортировка авторов по популярности:
SELECT
    A.FirstName,
    A.LastName,
    COUNT(B.BookID) AS NumberOfBooksBorrowed
FROM
    Authors AS A
INNER JOIN
    Books AS B ON A.AuthorID = B.AuthorID
INNER JOIN
    BorrowTransactions AS BT ON B.BookID = BT.BookID
GROUP BY
    A.AuthorID, A.FirstName, A.LastName
ORDER BY
    NumberOfBooksBorrowed DESC;
    
--книги, которые ни разу не брали:
SELECT
    Title
FROM
    Books
EXCEPT
SELECT
    Title
FROM
    Books
INNER JOIN
    BorrowTransactions ON Books.BookID = BorrowTransactions.BookID;
    
--Сортировка издательств по колличеству книг:
SELECT
    P.Name,
    COUNT(B.BookID) AS NumberOfBooks
FROM
    Publishers AS P
INNER JOIN
    Books AS B ON P.PublisherID = B.PublisherID
GROUP BY
    P.PublisherID, P.Name
ORDER BY
    NumberOfBooks DESC;
    
--Книги автора:
SELECT
    Title
FROM
    Books
WHERE
    AuthorID IN (
        SELECT
            AuthorID
        FROM
            Authors
        WHERE
            FirstName = 'Leo' AND LastName = 'Tolstoy'
    );

--Книги, которые читал человек:
SELECT DISTINCT
    b.Title
FROM Books AS b
JOIN BorrowTransactions AS bt
    ON b.BookID = bt.BookID
JOIN Borrowers AS br
    ON bt.BorrowerID = br.BorrowerID
WHERE
    br.FirstName = 'John' AND br.LastName = 'Doe';
