USE SalesAnalyticsDB;
GO

SELECT
    DB_NAME() AS DatabaseName,
    GETDATE() AS CurrentDate;
GO

SELECT
    name AS TableName
FROM sys.tables;
GO