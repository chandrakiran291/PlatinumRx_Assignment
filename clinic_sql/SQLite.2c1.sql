-- Q1: Revenue by sales channel
SELECT 
    sales_channel, 
    SUM(amount) AS revenue
FROM clinic_sales
WHERE strftime('%Y', datetime) = '2021'
GROUP BY sales_channel;