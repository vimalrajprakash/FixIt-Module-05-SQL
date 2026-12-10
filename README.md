# FixIt – Module 5: SQL & Database

## Project Name
FixIt – Service Hub

## Use Case
Customer Service Booking Tracking System

## Objective
Develop a relational database to manage customer details and service bookings, and generate customer activity reports using SQL joins and aggregate functions.

## Database Name
FixItModule5DB

## Database Tables

### Customers
- CustomerID (Primary Key)
- CustomerName
- City

### ServiceBookings
- BookingID (Primary Key)
- CustomerID (Foreign Key)
- BookingDate
- ServiceName
- Amount

## Assignment Tasks

### Task 1: Active Service Bookings
Use INNER JOIN to retrieve placed service bookings along with customer names, cities and booking amounts.

### Task 2: Inactive Customers
Use LEFT JOIN and IS NULL to identify customers who have never booked a service.

### Task 3: Customer Spending Summary
Use LEFT JOIN, GROUP BY, COUNT, SUM and COALESCE to calculate customer-wise booking counts and amounts, including customers with zero bookings.

## SQL Concepts Implemented
- CREATE DATABASE
- CREATE TABLE
- INSERT INTO
- SELECT
- Primary Key
- Foreign Key
- CHECK Constraint
- INNER JOIN
- LEFT JOIN
- GROUP BY
- ORDER BY
- COUNT()
- SUM()
- COALESCE()
- IS NULL

## Technologies Used
- Microsoft SQL Server
- SQL Server Management Studio (SSMS)
- SQL / T-SQL
- Git
- GitHub

## Project Files
- Database.sql – Database creation, table creation and sample data.
- Queries.sql – Three customer activity reporting queries.
- README.md – Assignment documentation.

## How to Execute
1. Open SQL Server Management Studio.
2. Connect to SQL Server.
3. Open and execute Database.sql once on a fresh database.
4. Open and execute Queries.sql.
5. Verify the three query result sets.

## Expected Results
- Total customers: 4
- Total bookings: 4
- Active customers: 3
- Inactive customers: 1
- Total booking value: Rs. 9000.00

## Conclusion
This module demonstrates how relational database concepts, SQL joins and aggregate functions can be applied to FixIt for customer activity tracking and business reporting.

This is a simplified assignment database using sample data, rather than the complete FixIt production database. Booking amounts do not represent verified payment transactions.
