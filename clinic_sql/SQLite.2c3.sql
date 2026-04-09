-- Q3: Monthly revenue, expense, profit
WITH revenue AS (
    SELECT 
        strftime('%m', datetime) AS month, 
        SUM(amount) AS total_revenue
    FROM clinic_sales
    GROUP BY month
),
expense AS (
    SELECT 
        strftime('%m', datetime) AS month, 
        SUM(amount) AS total_expense
    FROM expenses
    GROUP BY month
)
SELECT 
    r.month,
    r.total_revenue,
    e.total_expense,
    (r.total_revenue - e.total_expense) AS profit,
    CASE 
        WHEN (r.total_revenue - e.total_expense) > 0 THEN 'Profitable'
        ELSE 'Not Profitable'
    END AS status
FROM revenue r
JOIN expense e ON r.month = e.month;