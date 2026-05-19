-- ============================================================
-- Exercise 1 – Filtering with a comparison operator and a variable
-- ============================================================
USE sakila
GO

DECLARE @minDays INT = 6;
DECLARE @fromDate DATE = '2005-07-01';
DECLARE @toDate   DATE = '2006-07-31';

SELECT rental_id, rental_date, return_date, DATEDIFF(day, rental_date, return_date) AS RentalDays FROM dbo.rental
WHERE rental_date BETWEEN @fromDate AND @toDate
ORDER BY RentalDays DESC;
GO
-- ============================================================
-- Exercise 2 – Handle NULL with OR
-- ============================================================
DECLARE @minDays INT = 6;

SELECT
    COUNT(CASE WHEN DATEDIFF(day, rental_date, return_date) >= @minDays THEN 1 END) AS Rentals_Over_6_Days,
    COUNT(CASE WHEN DATEDIFF(day, rental_date, return_date) >= @minDays OR return_date IS NULL THEN 1 END) AS Rentals_Over_6_Days_Or_Never_Returned
FROM dbo.rental;
GO
-- ============================================================
-- Exercise 3 – BETWEEN with dates and a variable
-- ============================================================

DECLARE @fromDate DATE = '2005-07-01';
DECLARE @toDate DATE = '2005-07-31';

SELECT rental_id, rental_date, return_date, DATEDIFF(day, rental_date, return_date) AS RentalDays 
FROM dbo.rental

WHERE rental_date BETWEEN @fromDate AND @toDate 
AND DATEDIFF(day, rental_date, return_date) >= 5
ORDER BY rental_date;
GO

-- ============================================================
-- Exercise 4 – BETWEEN with dates, including NULLs
-- ============================================================

DECLARE @fromDate DATE = '2005-07-01';
DECLARE @toDate DATE = '2005-07-31';

SELECT rental_id, rental_date, return_date, DATEDIFF(day, rental_date, return_date) AS RentalDays
FROM dbo.rental

WHERE rental_date BETWEEN @fromDate AND @toDate 
AND DATEDIFF(day, rental_date, return_date) >= 5 OR return_date IS NULL
ORDER BY rental_date;
GO

-- ============================================================
-- Exercise 5 – BETWEEN with integers and GROUP BY
-- ============================================================

