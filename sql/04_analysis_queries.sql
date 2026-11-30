ALL EXTRACTED DATA

-- TOTALL RIDES BY RIDER TYPE --
SELECT
    member_casual,
    COUNT(*) AS total_rides
FROM trips_clean
GROUP BY member_casual;

-- AVERAGE RIDER DURATION --
SELECT
    member_casual,
    ROUND(EXTRACT(EPOCH FROM AVG(ride_length))/60, 2) AS avg_minutes
FROM trips_clean
GROUP BY member_casual;

-- RIDES BY DAY OF WEEK --
SELECT
    TRIM(weekday_name) AS weekday,
    member_casual,
    COUNT(*) AS rides
FROM trips_clean
GROUP BY weekday, member_casual
ORDER BY
CASE TRIM(weekday_name)
    WHEN 'Monday' THEN 1
    WHEN 'Tuesday' THEN 2
    WHEN 'Wednesday' THEN 3
    WHEN 'Thursday' THEN 4
    WHEN 'Friday' THEN 5
    WHEN 'Saturday' THEN 6
    WHEN 'Sunday' THEN 7
END,
member_casual;

-- MONTHLY USAGE TRENDS --
SELECT
    ride_year,
    TRIM(ride_month) AS ride_month,
    member_casual,
    COUNT(*) AS rides
FROM trips_clean
GROUP BY ride_year, ride_month, member_casual
ORDER BY ride_year,
CASE TRIM(ride_month)
    WHEN 'January' THEN 1
    WHEN 'February' THEN 2
    WHEN 'March' THEN 3
    WHEN 'April' THEN 4
    WHEN 'May' THEN 5
    WHEN 'June' THEN 6
    WHEN 'July' THEN 7
    WHEN 'August' THEN 8
    WHEN 'September' THEN 9
    WHEN 'October' THEN 10
    WHEN 'November' THEN 11
    WHEN 'December' THEN 12
END;

-- BIKE TYPE PREFERENCE --
SELECT
    rideable_type,
    member_casual,
    COUNT(*) AS rides
FROM trips_clean
GROUP BY rideable_type, member_casual
ORDER BY rideable_type, member_casual;

