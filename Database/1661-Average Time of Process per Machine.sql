-- Write your PostgreSQL query statement below
SELECT a1.machine_id, 
    ROUND(AVG(a2.timestamp - a1.timestamp):: numeric, 3) AS processing_time
FROM Activity AS a1
JOIN Activity AS a2
ON a1.machine_id = a2.machine_id AND a1.process_id = a2.process_id
WHERE a1.activity_type = 'start' AND a2.activity_type = 'end'
GROUP BY a1.machine_id


-- ::numeric

-- PostgreSQL-এ timestamp column-এর type float। তাই subtraction এবং AVG()-এর result সাধারণত double precision হয়।

-- PostgreSQL-এর ROUND(value, decimal_places)-এর দুই argument-যুক্ত version-এর জন্য numeric দরকার। তাই:
-- ::numeric দিয়ে numeric type-এ convert করছি।


-- Activity table
-- Start এবং end records
-- SELF JOIN
-- একই machine এবং process match করো
-- WHERE
-- Start এবং End row আলাদা করো
-- End - Start
-- প্রতিটি process-এর duration বের করো
-- GROUP BY + AVG()
-- প্রতিটি machine-এর average বের করো
-- ROUND(..., 3)
-- ৩ decimal place-এ final result