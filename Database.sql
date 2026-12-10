
-- FIXIT - SERVICE HUB
-- Module 5: SQL & Database
-- Customer Service Booking Tracking System

-- Create Database
IF DB_ID('FixItModule5DB') IS NULL
    CREATE DATABASE FixItModule5DB;
GO

USE FixItModule5DB;
GO

-- Create Customers Table
CREATE TABLE Customers
(
    CustomerID INT PRIMARY KEY,
    CustomerName VARCHAR(100) NOT NULL,
    City VARCHAR(100) NOT NULL
);

-- Create ServiceBookings Table
CREATE TABLE ServiceBookings
(
    BookingID INT PRIMARY KEY,
    CustomerID INT NOT NULL,
    BookingDate DATE NOT NULL,
    ServiceName VARCHAR(100) NOT NULL,
    Amount DECIMAL(10,2) NOT NULL,

    CONSTRAINT FK_CustomerBooking
        FOREIGN KEY (CustomerID)
        REFERENCES Customers(CustomerID),

    CONSTRAINT CK_BookingAmount
        CHECK (Amount >= 0)
);

-- Insert Customer Records
INSERT INTO Customers
(CustomerID, CustomerName, City)
VALUES
(1, 'Arjun', 'Salem'),
(2, 'Priya', 'Erode'),
(3, 'Karthik', 'Salem'),
(4, 'Divya', 'Rasipuram');

-- Insert Service Booking Records
INSERT INTO ServiceBookings
(BookingID, CustomerID, BookingDate, ServiceName, Amount)
VALUES
(101, 1, '2026-11-10', 'AC Repair', 2500.00),
(102, 1, '2026-11-15', 'Plumbing', 1200.00),
(103, 2, '2026-11-18', 'TV Repair', 4500.00),
(104, 4, '2026-12-01', 'Electrical', 800.00);

-- Display Customer Records
SELECT * FROM Customers;

-- Display Service Booking Records
SELECT * FROM ServiceBookings;
