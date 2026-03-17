SELECT
COUNT (*) AS trip_count,
EXTRACT(HOUR FROM tpep_pickup_datetime::timestamp) AS pickup_hour,
CASE payment_type
	WHEN 1 THEN 'Card'
	WHEN 2 THEN 'Cash'
	ELSE 'Other'
END AS payment_label,
ROUND(AVG(tip_amount::numeric), 2) AS avg_tip,
ROUND(AVG(tip_amount::numeric / NULLIF(fare_amount::numeric, 0)) * 100, 2) AS avg_tip_pct
FROM trips
WHERE payment_type IN (1,2)
GROUP BY pickup_hour, payment_label
ORDER BY pickup_hour, payment_label;