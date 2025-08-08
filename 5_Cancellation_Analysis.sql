--Cancellation Rates by Properties
SELECT
  h.property_name,
  count(*) as total_bookings,
  sum(case when b.booking_status = 'Cancelled' then 1 else 0 end) as cancelled_bookings,
  round(sum(case when b.booking_status = 'Cancelled' then 1 else 0 end) * 100.0 / count(*), 2) as cancellation_rate
FROM fact_bookings b
JOIN dim_hotels h on b.property_id = h.property_id
GROUP BY h.property_name
ORDER BY cancellation_rate desc;

--Revenue loss from Cancellations
SELECT
  h.property_name,
  sum(case when b.booking_status = 'Cancelled' then b.revenue_generated else 0 end) as potential_revenue_lost,
  round(sum(case when b.booking_status = 'Cancelled' then b.revenue_generated else 0 end) * 100.0 / sum(b.revenue_generated), 2) as pct_revenue_lost
FROM fact_bookings b
JOIN dim_hotels h on b.property_id = h.property_id
GROUP BY h.property_name
ORDER BY potential_revenue_lost desc;