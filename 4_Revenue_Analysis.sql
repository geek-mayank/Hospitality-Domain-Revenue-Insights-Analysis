--Revenue by Day Type (Weekday/Weekend)
SELECT
  d.day_type,
  sum(b.revenue_realized) as revenue,
  round(sum(b.revenue_realized) * 100.0 / (SELECT sum(revenue_realized) from fact_bookings), 2) as revenue_pct
from fact_bookings b
JOIN dim_date d on b.check_in_date::date = d.date::date
GROUP BY d.day_type;

--Monthly Revenue Growth
WITH monthly_revenue as (
  SELECT
    to_char(d.date::date, 'MM-YYYY') as month_year,
    sum(b.revenue_realized) as revenue
  FROM fact_bookings b
  JOIN dim_date d on b.check_in_date::date = d.date::date
  GROUP BY to_char(d.date::date, 'MM-YYYY')
)

SELECT
  month_year,
  revenue,
  LAG(revenue) over (ORDER BY to_date(month_year, 'MM-YYYY')) as prev_month_revenue,
  round((revenue - LAG(revenue) over (ORDER BY to_date(month_year, 'MM-YYYY'))) * 100.0 / LAG(revenue) over (ORDER BY to_date(month_year, 'MM-YYYY')), 2) as growth_pct
from monthly_revenue
ORDER BY to_date(month_year, 'MM-YYYY')