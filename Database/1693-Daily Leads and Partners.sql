-- Write your PostgreSQL query statement below
SELECT date_id, make_name, COUNT(DISTINCT lead_id) AS unique_leads, COUNT(DISTINCT partner_id) AS unique_partners

FROM DailySales
GROUP BY date_id, make_name;


-- প্রতিটি date + make
--         ↓
-- group করো
--         ↓
-- unique lead count করো
--         ↓
-- unique partner count করো