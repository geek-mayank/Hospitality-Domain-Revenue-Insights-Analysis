--Monthly bookings trends
SELECT
  to_char(booking_date, 'MM-YYYY') as month_year,
  count(*) as total_bookings,
  sum(revenue_generated) as total_revenue,
  round(avg(ratings_given)::numeric,2) as avg_rating
FROM
  fact_bookings
GROUP BY
  to_char(booking_date, 'MM-YYYY')
ORDER BY
  month_year;

--Property-wise Performance
SELECT
  h.property_name,
  h.city,
  count(*) as total_bookings,
  sum(b.revenue_realized) as realized_revenue,
  round(sum(b.revenue_realized) / count(*), 2) as avg_revenue_per_booking
FROM 
  fact_bookings b
JOIN dim_hotels h on b.property_id = h.property_id
WHERE b.booking_status = 'Checked Out'
GROUP BY h.property_name, h.city
ORDER BY realized_revenue desc;