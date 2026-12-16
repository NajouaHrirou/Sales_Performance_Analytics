
USE SalesAnalyticsDB;
GO

CREATE TABLE dbo.Dim_Customer (
    customer_key INT IDENTITY(1,1) PRIMARY KEY,
    customer_id VARCHAR(20) NOT NULL UNIQUE,
    customer_name VARCHAR(100),
    segment VARCHAR(30)
);
GO

INSERT INTO dbo.Dim_Customer (
    customer_id,
    customer_name,
    segment
)
SELECT DISTINCT
    customer_id,
    customer_name,
    segment
FROM dbo.Staging_Sales;
GO

-- Verification
SELECT COUNT(*) AS TotalCustomers
FROM dbo.Dim_Customer;
GO

SELECT TOP 10 *
FROM dbo.Dim_Customer;
GO
