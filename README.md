# Cab-Booking-System-SQL-Project
This project analyzes a Cab Booking System database using SQL to generate business insights related to bookings, customers, drivers, revenue, and ride trends.
# 🚖 Cab Booking System SQL Project

## Project Overview
This project analyzes a Cab Booking System database using SQL. The goal is to gain insights into customer bookings, driver performance, revenue generation, and ride trends.

## Database Tables
- Customers
- Drivers
- Cabs
- Bookings
- Payments

## SQL Concepts Used
- SELECT Statements
- WHERE Clause
- GROUP BY
- ORDER BY
- JOINs
- Aggregate Functions
- Subqueries
- Window Functions

## Business Questions Solved
1. Total number of rides completed.
2. Top customers by bookings.
3. Drivers with the highest earnings.
4. Most popular pickup locations.
5. Monthly booking trends.
6. Ride cancellation analysis.

## Sample Query

```sql
SELECT DriverID,
       SUM(Fare) AS Total_Earnings
FROM Bookings
WHERE Status = 'Completed'
GROUP BY DriverID
ORDER BY Total_Earnings DESC;
```

## Key Insights
- Identified peak booking periods.
- Found top-performing drivers.
- Analyzed customer booking behavior.
- Evaluated revenue and cancellation trends.


## Tools Used
- MySQL
- SQL
- GitHub
