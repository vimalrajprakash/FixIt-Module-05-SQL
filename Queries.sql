
-- FIXIT - SERVICE HUB
-- Module 5: Customer Activity Reports

USE FixItModule5DB;
GO

-- TASK 1: Active Service Bookings
-- Using INNER JOIN

SELECT
    B.BookingID,
    C.CustomerName,
    C.City,
    B.Amount
FROM Customers C
INNER JOIN ServiceBookings B
    ON C.CustomerID = B.CustomerID
ORDER BY B.BookingID;


-- TASK 2: Inactive Customers
-- Using LEFT JOIN

SELECT
    C.CustomerID,
    C.CustomerName,
    C.City
FROM Customers C
LEFT JOIN ServiceBookings B
    ON C.CustomerID = B.CustomerID
WHERE B.BookingID IS NULL
ORDER BY C.CustomerID;


-- TASK 3: Customer Spending Summary
-- Using LEFT JOIN, GROUP BY and Aggregate Functions

SELECT
    C.CustomerName,
    COUNT(B.BookingID) AS TotalBookings,
    COALESCE(SUM(B.Amount), 0) AS TotalAmount
FROM Customers C
LEFT JOIN ServiceBookings B
    ON C.CustomerID = B.CustomerID
GROUP BY
    C.CustomerID,
    C.CustomerName
ORDER BY C.CustomerID;
