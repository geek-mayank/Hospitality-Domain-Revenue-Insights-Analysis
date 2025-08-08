-- Update day_type to 'Weekend' for Fridays and Saturdays
UPDATE dim_date
SET day_type = 'weekend'
WHERE EXTRACT(DOW FROM date::timestamp) IN (5, 6); -- 5=Friday, 6=Saturday

SELECT 
    date,
    TO_CHAR(date::date, 'Day') AS day_name,
    day_type
FROM dim_date
WHERE EXTRACT(DOW FROM date::date) IN (1,2,3,4,5,6)  -- Fridays and Saturdays
ORDER BY date::date
LIMIT 10;