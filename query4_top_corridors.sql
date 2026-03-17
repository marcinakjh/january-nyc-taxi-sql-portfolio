WITH aggregate_trip_counts AS (
	SELECT
	"PULocationID",
	"DOLocationID",
	COUNT(*) AS trip_count,
	TO_CHAR(tpep_pickup_datetime::timestamp, 'Dy') AS day_of_week,
	EXTRACT(HOUR FROM tpep_pickup_datetime::timestamp) AS pickup_hour
	FROM trips
	WHERE "PULocationID" != "DOLocationID"
	GROUP BY day_of_week, pickup_hour, "PULocationID", "DOLocationID"
),
corridor_ranking AS (
	SELECT *,
	RANK()OVER (
	PARTITION BY day_of_week, pickup_hour
	ORDER BY trip_count DESC
	) AS corridor_rank
	FROM aggregate_trip_counts
)
SELECT *
FROM corridor_ranking
WHERE corridor_rank <= 5
ORDER BY day_of_week, pickup_hour, corridor_rank;