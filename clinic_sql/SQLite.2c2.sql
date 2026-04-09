-- Q2: Top 10 most valuable customers
SELECT 
    uid, 
    SUM(amount) AS total_spent
FROM clinic_sales
GROUP BY uid
ORDER BY total_spent DESC
LIMIT 10;