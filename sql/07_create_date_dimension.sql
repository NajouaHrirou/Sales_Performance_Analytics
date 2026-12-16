
USE SalesAnalyticsDB;
GO

CREATE TABLE dbo.Dim_Date (
    date_key INT PRIMARY KEY,
    full_date DATE NOT NULL UNIQUE,
    day_number INT,
    day_name VARCHAR(20),
    month_number INT,
    month_name VARCHAR(20),
    quarter_number INT,
    quarter_name VARCHAR(10),
    year_number INT
);
GO

-- Generate calendar dates
DECLARE @StartDate DATE = '2014-01-01';
DECLARE @EndDate DATE = '2017-12-31';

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
OPTION (MAXRECURSION 0);
GO

-- Verify
SELECT COUNT(*) AS TotalDates
FROM dbo.Dim_Date;
GO

SELECT TOP 10 *
FROM dbo.Dim_Date
ORDER BY full_date;
GO
