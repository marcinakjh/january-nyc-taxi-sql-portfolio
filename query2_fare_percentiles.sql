SELECT
ROUND(PERCENTILE_CONT(0.5) WITHIN GROUP (ORDER BY fare_amount)::numeric, 2) AS median_fare,
ROUND(PERCENTILE_CONT(0.9) WITHIN GROUP (ORDER BY fare_amount)::numeric, 2) AS "90thpct_fare",
ROUND((PERCENTILE_CONT(0.75) WITHIN GROUP (ORDER BY fare_amount) - PERCENTILE_CONT(0.25) WITHIN GROUP (ORDER BY fare_amount))::numeric, 2) AS iqr_fare,
"PULocationID" AS pickup_zone,
COUNT (*) AS trip_count,
ROUND(AVG(fare_amount::numeric), 2) AS avg_fare
FROM trips
WHERE fare_amount BETWEEN 2.5 AND 200
GROUP BY "PULocationID"
HAVING COUNT(*) > 500
ORDER BY IQR_fare DESC;