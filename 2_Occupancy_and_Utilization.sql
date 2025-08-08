--Room Category Occupancy
SELECT
  r.room_class,
  sum(fab.successful_bookings) as total_bookings,
  sum(fab.capacity) as total_capacity,
  round(sum(fab.successful_bookings) * 100.0 / sum(fab.capacity), 2) as occupancy_rate
FROM
  fact_aggregated_bookings fab
JOIN dim_rooms r on fab.room_category = r.room_id
GROUP BY r.room_class
ORDER BY occupancy_rate desc;

--Daily Occupancy Rates
SELECT
  d.date,
  d.day_type,
  sum(fab.successful_bookings) as bookings,
  sum(fab.capacity) as capacity,
  ROUND(SUM(fab.successful_bookings) * 100.0 / SUM(fab.capacity), 2) AS occupancy_pct
FROM
  fact_aggregated_bookings fab
JOIN dim_date d ON fab.check_in_date::date = d.date::date
GROUP BY d.date, d.day_type
ORDER BY d.date;