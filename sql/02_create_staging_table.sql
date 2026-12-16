
USE SalesAnalyticsDB;
GO

CREATE TABLE dbo.Staging_Sales (
    row_id INT NOT NULL PRIMARY KEY,
    order_id VARCHAR(20) NOT NULL,
    order_date DATE NOT NULL,
    ship_date DATE NOT NULL,
    ship_mode VARCHAR(30),
    customer_id VARCHAR(20) NOT NULL,
    customer_name VARCHAR(100),
    segment VARCHAR(30),
    country VARCHAR(50),
    city VARCHAR(100),
    state VARCHAR(100),
    postal_code INT NULL,
    region VARCHAR(30),
    product_id VARCHAR(30) NOT NULL,
    category VARCHAR(50),
    sub_category VARCHAR(50),
    product_name VARCHAR(255),
    sales DECIMAL(18,4),
    quantity INT,
    discount DECIMAL(8,4),
    profit DECIMAL(18,4)
);
GO

-- Verify table creation
SELECT
    COLUMN_NAME,
    DATA_TYPE,
    CHARACTER_MAXIMUM_LENGTH
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'Staging_Sales'
ORDER BY ORDINAL_POSITION;
GO

USE SalesAnalyticsDB;
GO

SELECT COUNT(*) AS TotalRows
FROM dbo.Staging_Sales;
GO

SELECT TOP 10 *
FROM dbo.Staging_Sales
ORDER BY row_id;
GO

SELECT
    SUM(sales) AS TotalSales,
    SUM(profit) AS TotalProfit,
    COUNT(DISTINCT order_id) AS TotalOrders,
    COUNT(DISTINCT customer_id) AS TotalCustomers,
    COUNT(DISTINCT product_id) AS TotalProducts,
    SUM(quantity) AS TotalQuantity
FROM dbo.Staging_Sales;
GO

SELECT
    region,
    SUM(sales) AS TotalSales,
    SUM(profit) AS TotalProfit,
    COUNT(DISTINCT order_id) AS TotalOrders
FROM dbo.Staging_Sales
GROUP BY region
ORDER BY TotalSales DESC;
GO