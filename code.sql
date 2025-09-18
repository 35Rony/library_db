-- Create the Database
CREATE DATABASE LibraryManagement;
USE LibraryManagement;

-- Table: Authors
CREATE TABLE Authors (
    AuthorID INT AUTO_INCREMENT PRIMARY KEY,
    FirstName VARCHAR(100) NOT NULL,
    LastName VARCHAR(100) NOT NULL,
    UNIQUE(FirstName, LastName) -- prevent duplicate author entries
);

-- Table: Books
CREATE TABLE Books (
    BookID INT AUTO_INCREMENT PRIMARY KEY,
    ISBN VARCHAR(20) NOT NULL UNIQUE,
    Title VARCHAR(255) NOT NULL,
    Category VARCHAR(100),
    PublishedYear YEAR,
    CopiesAvailable INT DEFAULT 0 CHECK (CopiesAvailable >= 0)
);

-- Table: BookAuthors (Many-to-Many between Books and Authors)
CREATE TABLE BookAuthors (
    BookID INT NOT NULL,
    AuthorID INT NOT NULL,
    PRIMARY KEY (BookID, AuthorID),
    FOREIGN KEY (BookID) REFERENCES Books(BookID) ON DELETE CASCADE,
    FOREIGN KEY (AuthorID) REFERENCES Authors(AuthorID) ON DELETE CASCADE
);

-- Table: Members
CREATE TABLE Members (
    MemberID INT AUTO_INCREMENT PRIMARY KEY,
    FirstName VARCHAR(100) NOT NULL,
    LastName VARCHAR(100) NOT NULL,
    Email VARCHAR(150) NOT NULL UNIQUE,
    Phone VARCHAR(20),
    DateJoined DATE DEFAULT CURRENT_DATE
);

-- Table: Librarians (One-to-One with Members if librarians are also members)
CREATE TABLE Librarians (
    LibrarianID INT AUTO_INCREMENT PRIMARY KEY,
    MemberID INT UNIQUE, -- One-to-One relationship
    HireDate DATE NOT NULL,
    FOREIGN KEY (MemberID) REFERENCES Members(MemberID) ON DELETE SET NULL
);

-- Table: BorrowTransactions
CREATE TABLE BorrowTransactions (
    TransactionID INT AUTO_INCREMENT PRIMARY KEY,
    BookID INT NOT NULL,
    MemberID INT NOT NULL,
    BorrowDate DATE NOT NULL DEFAULT CURRENT_DATE,
    DueDate DATE NOT NULL,
    ReturnDate DATE,
    LibrarianID INT,
    FOREIGN KEY (BookID) REFERENCES Books(BookID) ON DELETE CASCADE,
    FOREIGN KEY (MemberID) REFERENCES Members(MemberID) ON DELETE CASCADE,
    FOREIGN KEY (LibrarianID) REFERENCES Librarians(LibrarianID) ON DELETE SET NULL
);




-- Insert Authors
INSERT INTO Authors (FirstName, LastName) VALUES
('George', 'Orwell'),
('Harper', 'Lee'),
('J.K.', 'Rowling'),
('J.R.R.', 'Tolkien');

-- Insert Books
INSERT INTO Books (ISBN, Title, Category, PublishedYear, CopiesAvailable) VALUES
('9780451524935', '1984', 'Dystopian', 1949, 5),
('9780061120084', 'To Kill a Mockingbird', 'Classic', 1960, 3),
('9780747532743', 'Harry Potter and the Philosopher''s Stone', 'Fantasy', 1997, 7),
('9780261102385', 'The Hobbit', 'Fantasy', 1937, 4);

-- Link Books and Authors (BookAuthors table)
INSERT INTO BookAuthors (BookID, AuthorID) VALUES
(1, 1),  -- 1984 by George Orwell
(2, 2),  -- To Kill a Mockingbird by Harper Lee
(3, 3),  -- Harry Potter 1 by J.K. Rowling
(4, 4);  -- The Hobbit by J.R.R. Tolkien

-- Insert Members
INSERT INTO Members (FirstName, LastName, Email, Phone) VALUES
('Alice', 'Johnson', 'alice.johnson@example.com', '0712345678'),
('Bob', 'Smith', 'bob.smith@example.com', '0723456789'),
('Charlie', 'Brown', 'charlie.brown@example.com', '0734567890');

-- Insert Librarians (Alice is also a librarian)
INSERT INTO Librarians (MemberID, HireDate) VALUES
(1, '2022-01-10');

-- Insert BorrowTransactions
INSERT INTO BorrowTransactions (BookID, MemberID, BorrowDate, DueDate, LibrarianID) VALUES
(1, 2, '2025-09-01', '2025-09-15', 1),  -- Bob borrowed 1984
(3, 3, '2025-09-05', '2025-09-19', 1),  -- Charlie borrowed Harry Potter
(4, 2, '2025-09-10', '2025-09-24', 1);  -- Bob borrowed The Hobbit
