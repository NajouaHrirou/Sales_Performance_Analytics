USE SalesAnalyticsDB;
GO

CREATE TABLE dbo.Dim_Product (
    product_key INT IDENTITY(1,1) PRIMARY KEY,
    product_id VARCHAR(20) NOT NULL,
    product_name VARCHAR(255) NOT NULL,
    category VARCHAR(50),
    sub_category VARCHAR(50),

    CONSTRAINT UQ_Dim_Product_Product_Name
        UNIQUE (product_id, product_name)
);
GO

-- Verify table creation
SELECT *
FROM dbo.Dim_Product;
GO