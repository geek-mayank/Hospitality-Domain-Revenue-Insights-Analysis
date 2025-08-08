--Average Lenth of Stay
SELECT
  r.room_class,
  round(avg(b.checkout_date::date - b.check_in_date::date), 1) as avg_stay_days,
  round(avg(b.no_guests), 0) as avg_guests
FROM fact_bookings b
JOIN dim_rooms r on b.room_category = r.room_id
WHERE b.booking_status = 'Checked Out'
GROUP BY r.room_class;

--Booking Platform Performance
SELECT
  booking_platform,
  count(*) as total_bookings,
  sum(revenue_realized) as total_revenue,
  round(avg(ratings_given)::numeric,2) as avg_rating
FROM fact_bookings
GROUP BY booking_platform
ORDER BY total_revenue desc;