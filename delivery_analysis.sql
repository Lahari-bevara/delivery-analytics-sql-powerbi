USE myproject;
GO

SELECT
    DB_NAME() AS Current_Database;

    SELECT
    TABLE_SCHEMA,
    TABLE_NAME
FROM INFORMATION_SCHEMA.TABLES
WHERE TABLE_TYPE = 'BASE TABLE';

SELECT
    TABLE_SCHEMA,
    TABLE_NAME,
    COLUMN_NAME,
    DATA_TYPE
FROM INFORMATION_SCHEMA.COLUMNS
ORDER BY TABLE_NAME, ORDINAL_POSITION;

SELECT
    s.name AS Schema_Name,
    t.name AS Table_Name,
    SUM(p.rows) AS Total_Rows
FROM sys.tables t
JOIN sys.schemas s
    ON t.schema_id = s.schema_id
JOIN sys.partitions p
    ON t.object_id = p.object_id
WHERE p.index_id IN (0, 1)
GROUP BY s.name, t.name
ORDER BY t.name;

SELECT
    TABLE_SCHEMA,
    TABLE_NAME
FROM INFORMATION_SCHEMA.TABLES
WHERE TABLE_TYPE = 'BASE TABLE';

SELECT
    s.name AS Schema_Name,
    t.name AS Table_Name
FROM sys.tables t
JOIN sys.schemas s
    ON t.schema_id = s.schema_id;

    SELECT
    TABLE_NAME,
    COLUMN_NAME,
    DATA_TYPE
FROM INFORMATION_SCHEMA.COLUMNS
ORDER BY TABLE_NAME, ORDINAL_POSITION;

SELECT
    TABLE_NAME,
    COLUMN_NAME
FROM INFORMATION_SCHEMA.COLUMNS
WHERE COLUMN_NAME IN (
    'order_id',
    'status',
    'created_at',
    'city',
    'customer_id',
    'delivered_at',
    'total_amount'
)
ORDER BY TABLE_NAME, COLUMN_NAME;

SELECT
    TABLE_NAME,
    COLUMN_NAME
FROM INFORMATION_SCHEMA.COLUMNS
WHERE COLUMN_NAME = 'status';

SELECT
    status,
    COUNT(*) AS Total_Orders
FROM [dbo].[orders]
GROUP BY status
ORDER BY Total_Orders DESC;

SELECT COUNT(*) AS Total_Orders
FROM [dbo].[orders];

SELECT status, COUNT(*) AS Total_Orders
FROM [dbo].[orders]
GROUP BY status;

SELECT COUNT(*) AS Delivered_Orders
FROM [dbo].[orders]
WHERE status = 'delivered';

SELECT COUNT(*) AS Cancelled_Orders
FROM [dbo].[orders]
WHERE status = 'cancelled';

SELECT COUNT(*) AS Refunded_Orders
FROM [dbo].[orders]
WHERE status = 'refunded';

SELECT
    COLUMN_NAME,
    DATA_TYPE
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'orders'
ORDER BY ORDINAL_POSITION;

SELECT
    city,
    COUNT(*) AS Total_Orders
FROM [dbo].[orders]
GROUP BY city
ORDER BY Total_Orders DESC;

SELECT
    COLUMN_NAME,
    DATA_TYPE
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'orders'
ORDER BY ORDINAL_POSITION;

SELECT COLUMN_NAME
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'orders'
AND (
    COLUMN_NAME LIKE '%amount%'
    OR COLUMN_NAME LIKE '%price%'
    OR COLUMN_NAME LIKE '%total%'
    OR COLUMN_NAME LIKE '%gmv%'
);

SELECT
    city,
    SUM(TRY_CAST(gmv AS DECIMAL(18,2))) AS City_GMV
FROM [dbo].[orders]
GROUP BY city
ORDER BY City_GMV DESC;

SELECT TOP 10 created_at
FROM [dbo].[orders]
WHERE created_at IS NOT NULL;

SELECT
    CASE
        WHEN DATEPART(HOUR,
            DATEADD(MINUTE, 330,
                TRY_CONVERT(datetime2, REPLACE(created_at, 'T', ' '), 126)
            )
        ) BETWEEN 0 AND 3
        THEN 'Night'
        ELSE 'Day'
    END AS Order_Period,
    COUNT(*) AS Total_Orders
FROM [dbo].[orders]
WHERE created_at IS NOT NULL
GROUP BY
    CASE
        WHEN DATEPART(HOUR,
            DATEADD(MINUTE, 330,
                TRY_CONVERT(datetime2, REPLACE(created_at, 'T', ' '), 126)
            )
        ) BETWEEN 0 AND 3
        THEN 'Night'
        ELSE 'Day'
    END;

    SELECT
    CASE
        WHEN DATEPART(HOUR,
            DATEADD(MINUTE, 330,
                TRY_CONVERT(datetime2, REPLACE(created_at, 'T', ' '), 126)
            )
        ) BETWEEN 0 AND 3
        THEN 'Night'
        ELSE 'Day'
    END AS Order_Period,
    AVG(TRY_CAST(gmv AS DECIMAL(18,2))) AS Average_Order_Value
FROM [dbo].[orders]
WHERE created_at IS NOT NULL
GROUP BY
    CASE
        WHEN DATEPART(HOUR,
            DATEADD(MINUTE, 330,
                TRY_CONVERT(datetime2, REPLACE(created_at, 'T', ' '), 126)
            )
        ) BETWEEN 0 AND 3
        THEN 'Night'
        ELSE 'Day'
    END;

    SELECT
    COUNT(*) AS Total_Orders,
    SUM(CASE WHEN status = 'delivered' THEN 1 ELSE 0 END) AS Delivered_Orders,
    CAST(
        SUM(CASE WHEN status = 'delivered' THEN 1 ELSE 0 END) * 100.0
        / NULLIF(COUNT(*), 0)
        AS DECIMAL(5,2)
    ) AS Delivery_Success_Rate
FROM [dbo].[orders];

SELECT
    COUNT(*) AS Total_Orders,
    SUM(CASE WHEN status = 'refunded' THEN 1 ELSE 0 END) AS Refunded_Orders,
    CAST(
        SUM(CASE WHEN status = 'refunded' THEN 1 ELSE 0 END) * 100.0
        / NULLIF(COUNT(*), 0)
        AS DECIMAL(5,2)
    ) AS Refund_Rate
FROM [dbo].[orders];