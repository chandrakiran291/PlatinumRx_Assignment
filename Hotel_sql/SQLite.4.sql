--Q4: Most & Least ordered item per month
WITH item_summary AS (
    SELECT 
        strftime('%m', bc.bill_date) AS month,
        i.item_name,
        SUM(bc.item_quantity) AS total_qty
    FROM booking_commercials bc
    JOIN items i ON bc.item_id = i.item_id
    WHERE strftime('%Y', bc.bill_date) = '2021'
    GROUP BY month, i.item_name
),
ranked AS (
    SELECT *,
           RANK() OVER (PARTITION BY month ORDER BY total_qty DESC) AS rnk_high,
           RANK() OVER (PARTITION BY month ORDER BY total_qty ASC) AS rnk_low
    FROM item_summary
)
SELECT *
FROM ranked
WHERE rnk_high = 1 OR rnk_low = 1;