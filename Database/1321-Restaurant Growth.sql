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


--  WITH ব্যবহার করে আমরা একটি temporary result তৈরি করতে পারি। এটাকে বলে CTE (Common Table Expression)।

-- সহজভাবে:
-- - প্রথমে একটা query চালাব।
-- - তার result-কে একটা নাম দেব।
-- - পরবর্তী query-তে সেই result ব্যবহার করব।
-- এখানে: daily_total হলো আমাদের CTE-এর নাম।