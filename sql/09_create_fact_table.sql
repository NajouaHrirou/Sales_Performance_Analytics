USE SalesAnalyticsDB;
GO

CREATE TABLE dbo.Fact_Sales (
    sales_key INT IDENTITY(1,1) PRIMARY KEY,
    row_id INT NOT NULL UNIQUE,
    order_id VARCHAR(20) NOT NULL,

    order_date_key INT NOT NULL,
    ship_date_key INT NOT NULL,
    customer_key INT NOT NULL,
    product_key INT NOT NULL,
    geography_key INT NOT NULL,

    ship_mode VARCHAR(50),
    sales DECIMAL(18,2) NOT NULL,
    quantity INT NOT NULL,
    discount DECIMAL(5,2) NOT NULL,
    profit DECIMAL(18,2) NOT NULL,

    CONSTRAINT FK_Fact_Sales_OrderDate
        FOREIGN KEY (order_date_key)
        REFERENCES dbo.Dim_Date(date_key),

    CONSTRAINT FK_Fact_Sales_ShipDate
        FOREIGN KEY (ship_date_key)
        REFERENCES dbo.Dim_Date(date_key),

    CONSTRAINT FK_Fact_Sales_Customer
        FOREIGN KEY (customer_key)
        REFERENCES dbo.Dim_Customer(customer_key),

    CONSTRAINT FK_Fact_Sales_Product
        FOREIGN KEY (product_key)
        REFERENCES dbo.Dim_Product(product_key),

    CONSTRAINT FK_Fact_Sales_Geography
        FOREIGN KEY (geography_key)
        REFERENCES dbo.Dim_Geography(geography_key)
);
GO