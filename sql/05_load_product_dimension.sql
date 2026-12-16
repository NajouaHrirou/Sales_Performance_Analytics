
USE SalesAnalyticsDB;
GO

-- 1. Remove the incorrect uniqueness constraint
ALTER TABLE dbo.Dim_Product
DROP CONSTRAINT UQ__Dim_Prod__47027DF46B2C6C43;
GO

-- 2. Insert distinct product combinations
INSERT INTO dbo.Dim_Product (
    product_id,
    product_name,
    category,
    sub_category
)
SELECT DISTINCT
    product_id,
    product_name,
    category,
    sub_category
FROM dbo.Staging_Sales;
GO

-- 3. Add a composite uniqueness constraint
ALTER TABLE dbo.Dim_Product
ADD CONSTRAINT UQ_Dim_Product_Product_Name
UNIQUE (product_id, product_name);
GO

-- 4. Verify
SELECT COUNT(*) AS TotalProductRecords
FROM dbo.Dim_Product;
GO

SELECT *
FROM dbo.Dim_Product
WHERE product_id = 'FUR-BO-10002213';
GO
