-- RECENCY, FREQUENCY AND MONETARY (RFM)

WITH Last_purchase AS (
SELECT
CustomerID AS Customer_Id,
COUNT (DISTINCT Invoice_no) AS Frequency,
SUM(Quantity) AS Quantity_bought,
SUM(UnitPrice * Quantity) AS Monetary,
MAX(InvoiceDate) AS Last_purchase_day
FROM clean_transactions
GROUP BY CustomerID
),
reference_date AS (
SELECT
MAX(InvoiceDate) AS Max_date
FROM clean_transactions 
),
RFM_base AS (
SELECT
l.Customer_Id,
l.Quantity_bought,
l.Last_purchase_day,
DATEDIFF(DAY,l.Last_purchase_day,r.Max_date) AS Recency,
l.Frequency,
l.Monetary
FROM Last_purchase l
CROSS JOIN reference_date r
),
RFM_score AS (
SELECT 
Customer_Id,
Quantity_bought,
Last_purchase_day,
Recency,
Frequency,
Monetary,
NTILE(5) OVER (ORDER BY Recency DESC) AS R_score,
NTILE(5) OVER (ORDER BY Frequency ASC) AS F_score,
NTILE(5) OVER (ORDER BY Monetary ASC) AS M_score
FROM RFM_base
)
SELECT
*,
R_score + F_score + M_score AS R_F_M_Score,
CONCAT(R_score,F_score,M_score) AS RFM_Segment_code,
CASE WHEN R_score + F_score + M_score >= 13 THEN 'Champions'
	 WHEN R_score + F_score + M_score BETWEEN 10 AND 12 THEN 'Loyal Customers'
	 WHEN R_score + F_score + M_score BETWEEN 7 AND 9 THEN 'Potential Loyalists'
	 WHEN R_score + F_score + M_score BETWEEN 4 AND 6 THEN 'At Risk'
	 ELSE 'Dormant'
END AS Customers_segment
FROM
RFM_score;

-- INSERTING IT INTO A NEW TABLE
WITH Last_purchase AS (
SELECT
CustomerID AS Customer_Id,
COUNT (DISTINCT Invoice_no) AS Frequency,
SUM(Quantity) AS Quantity_bought,
SUM(UnitPrice * Quantity) AS Monetary,
MAX(InvoiceDate) AS Last_purchase_day
FROM clean_transactions
GROUP BY CustomerID
),
reference_date AS (
SELECT
MAX(InvoiceDate) AS Max_date
FROM clean_transactions 
),
RFM_base AS (
SELECT
l.Customer_Id,
l.Quantity_bought,
l.Last_purchase_day,
DATEDIFF(DAY,l.Last_purchase_day,r.Max_date) AS Recency,
l.Frequency,
l.Monetary
FROM Last_purchase l
CROSS JOIN reference_date r
),
RFM_score AS (
SELECT 
Customer_Id,
Quantity_bought,
Last_purchase_day,
Recency,
Frequency,
Monetary,
NTILE(5) OVER (ORDER BY Recency DESC) AS R_score,
NTILE(5) OVER (ORDER BY Frequency ASC) AS F_score,
NTILE(5) OVER (ORDER BY Monetary ASC) AS M_score
FROM RFM_base
),
Customer_segments AS (
SELECT 
*,
R_score + F_score + M_score AS R_F_M_Score,
CONCAT(R_score,F_score,M_score) AS RFM_Segment_code,
CASE WHEN R_score + F_score + M_score >= 13 THEN 'Champions'
	 WHEN R_score + F_score + M_score BETWEEN 10 AND 12 THEN 'Loyal Customers'
	 WHEN R_score + F_score + M_score BETWEEN 7 AND 9 THEN 'Potential Loyalists'
	 WHEN R_score + F_score + M_score BETWEEN 4 AND 6 THEN 'At Risk'
	 ELSE 'Dormant'
END AS Customers_segment
FROM
RFM_score
)
SELECT * INTO rfm_segments
FROM Customer_segments;

SELECT
*
FROM rfm_segments