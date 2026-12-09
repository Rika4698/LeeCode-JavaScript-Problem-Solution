-- Write your PostgreSQL query statement below
WITH daily_total AS (
    SELECT visited_on, SUM(amount) AS daily_amount
    FROM Customer
    GROUP BY visited_on
),

seven_day_total AS (
    SELECT visited_on,
    SUM(daily_amount) OVER (
        ORDER BY visited_on
        ROWS BETWEEN 6 PRECEDING AND CURRENT ROW
    ) AS amount
    FROM daily_total
)



SELECT visited_on, amount,
   ROUND(amount / 7.0, 2) AS average_amount
 FROM   seven_day_total
 WHERE visited_on >= (
    SELECT MIN(visited_on) + 6
    FROM Customer
 )
 ORDER BY visited_on