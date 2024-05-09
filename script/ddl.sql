CREATE TABLE Publishers (
    PublisherID INT PRIMARY KEY,
    Name VARCHAR(100) NOT NULL
);

CREATE TABLE Authors (
    AuthorID INT PRIMARY KEY,
    FirstName VARCHAR(100) NOT NULL,
    LastName VARCHAR(100) NOT NULL
);

CREATE TABLE Books (
    BookID INT PRIMARY KEY,
    Title VARCHAR(255) NOT NULL,
    ISBN VARCHAR(130) UNIQUE,
    AuthorID INT REFERENCES Authors(AuthorID),
    PublisherID INT REFERENCES Publishers(PublisherID),
    Quantity INT DEFAULT 1
);

CREATE TABLE Borrowers (
    BorrowerID INT PRIMARY KEY,
    FirstName VARCHAR(100) NOT NULL,
    LastName VARCHAR(100) NOT NULL,
    Email VARCHAR(255) UNIQUE,
    Phone VARCHAR(20) UNIQUE
);

CREATE TABLE BorrowTransactions (
    BookID INT REFERENCES Books(BookID),
    BorrowerID INT REFERENCES Borrowers(BorrowerID),
    BorrowDate DATE NOT NULL,
    ReturnDate DATE
);
