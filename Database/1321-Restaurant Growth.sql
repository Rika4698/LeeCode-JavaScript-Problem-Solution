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


-- SUM() OVER() কী করছে?
-- এখন সবচেয়ে গুরুত্বপূর্ণ অংশ:
-- SUM(daily_amount) OVER (
--     ORDER BY visited_on
--     ROWS BETWEEN 6 PRECEDING AND CURRENT ROW
-- ) AS amount


-- এটাকে বলে Window Function। এর কাজ হলো প্রতিটি দিনের জন্য আগের ৬ দিনসহ বর্তমান দিনের total income বের করা।

-- এখানে কয়েকটি বিষয় বুঝতে হবে।

-- A. SUM(daily_amount)
-- এটি daily income যোগ করে।

-- যেমন:
-- 100 + 110 + 120 + 130 + 110 + 140 + 150 Result: 860


-- B. OVER() বলে দেয় কোন rows-এর উপর calculation হবে। সাধারণ SUM() পুরো group-এর total বের করে। কিন্তু SUM() OVER() ব্যবহার করলে প্রতিটি row-এর জন্য আলাদা calculation করা যায়।

-- C. ORDER BY visited_on এটি date অনুযায়ী পুরোনো থেকে নতুন সাজায়।

-- যেমন:
-- 2019-01-01
-- 2019-01-02
-- 2019-01-03
-- 2019-01-04
-- ...
-- 2019-01-10


-- কারণ আমাদের প্রতিদিনের income ধারাবাহিকভাবে হিসাব করতে হবে।

-- D. ROWS BETWEEN 6 PRECEDING AND CURRENT ROW
-- এটাই সবচেয়ে গুরুত্বপূর্ণ অংশ।



-- এর অর্থ:
-- - 6 PRECEDING = বর্তমান row-এর আগের ৬টি row।
-- - CURRENT ROW = বর্তমান row নিজেই।
-- অর্থাৎ:

-- আগের ৬ দিন + বর্তমান দিন = মোট ৭ দিন।