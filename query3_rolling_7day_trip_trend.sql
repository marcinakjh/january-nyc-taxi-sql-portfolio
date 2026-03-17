WITH daily_trips AS(
	SELECT 
	 tpep_pickup_datetime::date AS pickup_date,
	 COUNT(*) AS daily_trips,
	 ROUND(SUM(total_amount::numeric), 0) AS daily_revenue
	FROM trips
	GROUP BY pickup_date
)
SELECT pickup_date, daily_trips, daily_revenue,
ROUND(AVG(daily_trips::numeric) OVER(
	ORDER BY pickup_date
	ROWS BETWEEN 6 PRECEDING AND CURRENT ROW
), 0) AS rolling_7d_trips,
ROUND(AVG(daily_revenue::numeric) OVER (
	ORDER BY pickup_date
	ROWS BETWEEN 6 PRECEDING AND CURRENT ROW
), 0) AS rolling_7d_revenue
FROM daily_trips
ORDER BY pickup_date;