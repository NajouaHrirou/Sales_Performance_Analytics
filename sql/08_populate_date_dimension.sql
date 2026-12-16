

USE SalesAnalyticsDB;
GO

DECLARE @StartDate DATE = '2018-01-01';
DECLARE @EndDate DATE = '2018-01-05';

WITH Calendar AS (
    SELECT @StartDate AS CalendarDate

    UNION ALL

    SELECT DATEADD(DAY, 1, CalendarDate)
    FROM Calendar
    WHERE CalendarDate < @EndDate
)

INSERT INTO dbo.Dim_Date (
    date_key,
    full_date,
    day_number,
    day_name,
    month_number,
    month_name,
    quarter_number,
    quarter_name,
    year_number
)
SELECT
    CONVERT(INT, FORMAT(CalendarDate, 'yyyyMMdd')),
    CalendarDate,
    DAY(CalendarDate),
    DATENAME(WEEKDAY, CalendarDate),
    MONTH(CalendarDate),
    DATENAME(MONTH, CalendarDate),
    DATEPART(QUARTER, CalendarDate),
    CONCAT('Q', DATEPART(QUARTER, CalendarDate)),
    YEAR(CalendarDate)
FROM Calendar
WHERE NOT EXISTS (
    SELECT 1
    FROM dbo.Dim_Date d
    WHERE d.full_date = Calendar.CalendarDate
)
OPTION (MAXRECURSION 0);
GO

-- Verification
SELECT
    COUNT(*) AS TotalDates,
    MIN(full_date) AS FirstDate,
    MAX(full_date) AS LastDate
FROM dbo.Dim_Date;
GO

UNION ALL

SELECT 'Dim_Date',
       COUNT(*)
FROM dbo.Dim_Date;
GO

USE SalesAnalyticsDB;
GO

SELECT
    COUNT(*) AS TotalDates,
    MIN(full_date) AS FirstDate,
    MAX(full_date) AS LastDate
FROM dbo.Dim_Date;
GO

SELECT *
FROM dbo.Dim_Date
WHERE full_date BETWEEN '2018-01-01' AND '2018-01-05'
ORDER BY full_date;
GO


USE SalesAnalyticsDB;
GO

-- Verify customer matching
SELECT COUNT(*) AS MissingCustomers
FROM dbo.Staging_Sales s
LEFT JOIN dbo.Dim_Customer c
    ON s.customer_id = c.customer_id
WHERE c.customer_key IS NULL;
GO

-- Verify product matching
SELECT COUNT(*) AS MissingProducts
FROM dbo.Staging_Sales s
LEFT JOIN dbo.Dim_Product p
    ON s.product_id = p.product_id
    AND s.product_name = p.product_name
WHERE p.product_key IS NULL;
GO

-- Verify geography matching
SELECT COUNT(*) AS MissingGeographies
FROM dbo.Staging_Sales s
LEFT JOIN dbo.Dim_Geography g
    ON s.country = g.country
    AND s.region = g.region
    AND s.state = g.state
    AND s.city = g.city
    AND (
        s.postal_code = g.postal_code
        OR (s.postal_code IS NULL AND g.postal_code IS NULL)
    )
WHERE g.geography_key IS NULL;
GO

-- Verify order date matching
SELECT COUNT(*) AS MissingOrderDates
FROM dbo.Staging_Sales s
LEFT JOIN dbo.Dim_Date d
    ON s.order_date = d.full_date
WHERE d.date_key IS NULL;
GO

-- Verify shipping date matching
SELECT COUNT(*) AS MissingShipDates
FROM dbo.Staging_Sales s
LEFT JOIN dbo.Dim_Date d
    ON s.ship_date = d.full_date
WHERE d.date_key IS NULL;
GO
