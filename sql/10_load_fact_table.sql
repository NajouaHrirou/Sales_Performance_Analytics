USE SalesAnalyticsDB;
GO

INSERT INTO dbo.Fact_Sales (
    row_id,
    order_id,
    order_date_key,
    ship_date_key,
    customer_key,
    product_key,
    geography_key,
    ship_mode,
    sales,
    quantity,
    discount,
    profit
)
SELECT
    s.row_id,
    s.order_id,
    od.date_key,
    sd.date_key,
    c.customer_key,
    p.product_key,
    g.geography_key,
    s.ship_mode,
    s.sales,
    s.quantity,
    s.discount,
    s.profit
FROM dbo.Staging_Sales s

INNER JOIN dbo.Dim_Customer c
    ON s.customer_id = c.customer_id

INNER JOIN dbo.Dim_Product p
    ON s.product_id = p.product_id
    AND s.product_name = p.product_name

INNER JOIN dbo.Dim_Geography g
    ON s.country = g.country
    AND s.region = g.region
    AND s.state = g.state
    AND s.city = g.city
    AND (
        s.postal_code = g.postal_code
        OR (s.postal_code IS NULL AND g.postal_code IS NULL)
    )

INNER JOIN dbo.Dim_Date od
    ON s.order_date = od.full_date

INNER JOIN dbo.Dim_Date sd
    ON s.ship_date = sd.full_date;
GO

USE SalesAnalyticsDB;
GO

-- 1. Nombre total de lignes
SELECT
    COUNT(*) AS TotalRows,
    COUNT(DISTINCT row_id) AS UniqueRows,
    COUNT(DISTINCT order_id) AS TotalOrders
FROM dbo.Fact_Sales;
GO

-- 2. Vérification des montants
SELECT
    SUM(s.sales) AS StagingTotalSales,
    SUM(f.sales) AS FactTotalSales,
    SUM(s.profit) AS StagingTotalProfit,
    SUM(f.profit) AS FactTotalProfit
FROM dbo.Staging_Sales s
CROSS JOIN dbo.Fact_Sales f
WHERE 1 = 0;
GO

SELECT
    (SELECT SUM(sales)
     FROM dbo.Staging_Sales) AS StagingTotalSales,

    (SELECT SUM(sales)
     FROM dbo.Fact_Sales) AS FactTotalSales,

    (SELECT SUM(profit)
     FROM dbo.Staging_Sales) AS StagingTotalProfit,

    (SELECT SUM(profit)
     FROM dbo.Fact_Sales) AS FactTotalProfit;
GO

SELECT
    (SELECT SUM(sales)
     FROM dbo.Staging_Sales) AS StagingTotalSales,

    (SELECT SUM(sales)
     FROM dbo.Fact_Sales) AS FactTotalSales,

    (SELECT SUM(profit)
     FROM dbo.Staging_Sales) AS StagingTotalProfit,

    (SELECT SUM(profit)
     FROM dbo.Fact_Sales) AS FactTotalProfit;
GO