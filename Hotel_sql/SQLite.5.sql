--Q5: 2nd highest bill per month

WITH bill_summary AS (
    SELECT 
        strftime('%m', bc.bill_date) AS month,
        bc.bill_id,
        SUM(bc.item_quantity * i.item_rate) AS total_bill
    FROM booking_commercials bc
    JOIN items i ON bc.item_id = i.item_id
    GROUP BY month, bc.bill_id
),
ranked AS (
    SELECT *,
           RANK() OVER (PARTITION BY month ORDER BY total_bill DESC) AS rnk
    FROM bill_summary
)
SELECT *
FROM ranked
WHERE rnk = 2;