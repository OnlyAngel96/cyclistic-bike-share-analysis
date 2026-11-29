Data validation checks


-- Verify ride length values --
SELECT
    MIN(ride_length) AS shortest_ride,
    MAX(ride_length) AS longest_ride
FROM trips_clean;

-- Verify weekday values --
SELECT DISTINCT weekday_name
FROM trips_clean
ORDER BY weekday_name;

-- Verify year values --
SELECT DISTINCT ride_year
FROM trips_clean
ORDER BY ride_year;

-- Verify total rows imported --
SELECT COUNT(*)
FROM trips;

-- Check for duplicate ride IDs --
SELECT
    COUNT(*) AS total_rows,
    COUNT(DISTINCT ride_id) AS unique_ride_ids
FROM trips;

-- Check for missing ride IDs --
SELECT
    COUNT(*) AS null_ride_ids
FROM trips
WHERE ride_id IS NULL;

-- Check for rides with invalid timestamps --
SELECT COUNT(*) AS invalid_rides
FROM trips
WHERE ended_at < started_at;

-- Verify row count after cleaning --
SELECT COUNT(*)
FROM trips_clean;
