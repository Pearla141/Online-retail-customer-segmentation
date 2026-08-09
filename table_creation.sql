-- Creating dimension tables
SELECT
ROW_NUMBER () OVER (ORDER BY Country) AS CountryID,
Country
INTO dim_country
FROM (
SELECT 
	DISTINCT Country
FROM
clean_transactions)t;

WITH CleanProducts AS (
    SELECT
        Stock_code,
        Description,
        ROW_NUMBER() OVER (
            PARTITION BY Stock_code
            ORDER BY InvoiceDate DESC
        ) AS rn
    FROM clean_transactions
  )
SELECT
    ROW_NUMBER() OVER (ORDER BY Stock_code) AS ProductID,
    Stock_code,
    Description
INTO dim_products
FROM CleanProducts
WHERE rn = 1;

WITH MinMax AS (
    SELECT
        MIN(CAST(InvoiceDate AS DATE)) AS Min_date,
        MAX(CAST(InvoiceDate AS DATE)) AS Max_date
    FROM clean_transactions
),
Numbers AS (
    SELECT TOP (10000)
        ROW_NUMBER() OVER (ORDER BY (SELECT NULL)) - 1 AS n
    FROM sys.objects
)
SELECT
    DATEADD(DAY, n, Min_date) AS Date,
    YEAR(DATEADD(DAY, n, Min_date)) AS Year,
    MONTH(DATEADD(DAY, n, Min_date)) AS Month,
    DATENAME(MONTH, DATEADD(DAY, n, Min_date)) AS MonthName,
    DAY(DATEADD(DAY, n, Min_date)) AS Day,
    DATEPART(QUARTER, DATEADD(DAY, n, Min_date)) AS Quarter,
    DATENAME(WEEKDAY, DATEADD(DAY, n, Min_date)) AS Weekday
INTO dim_date
FROM MinMax
JOIN Numbers
    ON n <= DATEDIFF(DAY, Min_date, Max_date);

    