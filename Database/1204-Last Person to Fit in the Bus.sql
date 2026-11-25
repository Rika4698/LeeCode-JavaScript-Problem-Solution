-- Write your PostgreSQL query statement below
SELECT person_name
FROM (
    SELECT person_name,
    SUM(weight) OVER (ORDER BY turn) AS total_weight
    FROM Queue

) AS q
WHERE total_weight <= 1000
ORDER BY total_weight DESC
LIMIT 1;

-- সাধারণ SUM(): SUM(weight)

-- পুরো group/table-এর total বের করে।

-- কিন্তু:
-- SUM(weight) OVER (...)

-- প্রতিটি row-এর জন্য calculation করে।

-- উদাহরণ:
-- SUM(weight) OVER (ORDER BY turn)

-- মানে:
-- Row 1 → Row 1 পর্যন্ত sum
-- Row 2 → Row 1 + Row 2
-- Row 3 → Row 1 + Row 2 + Row 3
-- Row 4 → Row 1 + Row 2 + Row 3 + Row 4
-- ...

-- এটাকেই running total / cumulative sum বলে। এই problem-এর মূল concept-টাই হলো এই running total।


-- তাই এখন তোমার জন্য এইটাই মনে রাখা সহজ:
-- SUM(column) OVER (ORDER BY another_column) = running total

-- Shortcut মনে রাখো:
-- SUM() OVER → running total → WHERE <= 1000 → ORDER BY DESC → LIMIT 1.