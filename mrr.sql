WITH expanded AS (

SELECT
    invoice_id,
    DATE_TRUNC('month', start_date) + i * INTERVAL '1 month' AS month,
    amount / months AS mrr
FROM 
	invoices
CROSS JOIN LATERAL range(0, CAST(months AS BIGINT)) AS r(i)
)

SELECT
    month,
    SUM(mrr) AS total_mrr
FROM 
	expanded
WHERE 
	month >= DATE_TRUNC('month', CURRENT_DATE) - INTERVAL '12 months'
	AND month < DATE_TRUNC('month', CURRENT_DATE)
GROUP BY 
	month
ORDER BY 
	month;
