
USE SalesAnalyticsDB;
GO

-- 1. Create geography dimension
CREATE TABLE dbo.Dim_Geography (
    geography_key INT IDENTITY(1,1) PRIMARY KEY,
    country VARCHAR(50),
    region VARCHAR(30),
    state VARCHAR(100),
    city VARCHAR(100),
    postal_code INT
);
GO

-- 2. Insert distinct geographical combinations
INSERT INTO dbo.Dim_Geography (
    country,
    region,
    state,
    city,
    postal_code
)
SELECT DISTINCT
    country,
    region,
    state,
    city,
    postal_code
FROM dbo.Staging_Sales;
GO

-- 3. Verify
SELECT COUNT(*) AS TotalGeographies
FROM dbo.Dim_Geography;
GO

-- 4. Display sample
SELECT TOP 10 *
FROM dbo.Dim_Geography
ORDER BY geography_key;
GO
