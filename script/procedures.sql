--Выдача книги
CREATE PROCEDURE BorrowBook(
    IN UserName VARCHAR(100),
    IN BookTitle VARCHAR(255),
    IN BorrowDate DATE
    IN ReturnDate DATE
)
AS
BEGIN
    DECLARE UserID INT;
    SET UserID = (SELECT BorrowerID FROM Borrowers WHERE FirstName = UserName);

    DECLARE BookID INT;
    SET BookID = (SELECT BookID FROM Books WHERE Title = BookTitle);

    IF NOT EXISTS (SELECT 1 FROM Books WHERE BookID = BookID AND Quantity > 0)
    BEGIN
        RETURN;
    END IF;

    UPDATE Books
    SET Quantity = Quantity - 1
    WHERE BookID = BookID;

    INSERT INTO BorrowTransactions (BookID, BorrowerID, BorrowDate, ReturnDate)
    VALUES (BookID, UserID, BorrowDate, ReturnDate);
END;

--Возврат книги
CREATE PROCEDURE ReturnBook(
    IN UserName VARCHAR(100),
    IN BookTitle VARCHAR(255),
)
AS
BEGIN
    DECLARE UserID INT;
    SET UserID = (SELECT BorrowerID FROM Borrowers WHERE FirstName = UserName);

    DECLARE BookID INT;
    SET BookID = (SELECT BookID FROM Books WHERE Title = BookTitle);

    UPDATE Books
    SET Quantity = Quantity + 1
    WHERE BookID = BookID;
END;

--Добавление нового пользователя
CREATE PROCEDURE AddBorrower(
    IN FirstName VARCHAR(100),
    IN LastName VARCHAR(100),
    IN Email VARCHAR(255),
    IN Phone VARCHAR(20)
)
AS
BEGIN
    INSERT INTO Borrowers (FirstName, LastName, Email, Phone)
    VALUES (FirstName, LastName, Email, Phone);
END;
