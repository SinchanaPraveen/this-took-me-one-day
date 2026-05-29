-- Query 1: Tip rate by payment type
SELECT payment_type, COUNT(*) AS trips, ROUND(AVG(tip_amount)::numeric, 2) AS avg_tip, ROUND(AVG(tip_amount/NULLIF(fare_amount,0)*100)::numeric, 2) AS tip_pct FROM fct_trips GROUP BY payment_type ORDER BY avg_tip DESC;

-- Query 2: Top 5 most profitable pickup locations
SELECT pickup_location_id, COUNT(*) AS total_trips, ROUND(SUM(total_amount)::numeric, 2) AS total_revenue, ROUND(AVG(total_amount)::numeric, 2) AS avg_revenue FROM fct_trips GROUP BY pickup_location_id ORDER BY total_revenue DESC LIMIT 5;

-- Query 3: Average trip duration by hour
SELECT EXTRACT(HOUR FROM pickup_datetime) AS hour, ROUND(AVG(trip_duration_minutes)::numeric, 2) AS avg_duration_mins, ROUND(AVG(trip_distance)::numeric, 2) AS avg_distance FROM fct_trips GROUP BY hour ORDER BY hour;

-- Query 4: Daily revenue trend
SELECT DATE(pickup_datetime) AS trip_date, COUNT(*) AS total_trips, ROUND(SUM(total_amount)::numeric, 2) AS daily_revenue FROM fct_trips GROUP BY trip_date ORDER BY trip_date;