/*
Data cleaning steps
*/

-- Removed rides where the end time occurs before the start time --
CREATE TABLE trips_clean AS
SELECT *
FROM trips
WHERE ended_at >= started_at;

-- Create ride length column --
ALTER TABLE trips_clean
ADD COLUMN ride_length INTERVAL;

UPDATE trips_clean
SET ride_length = ended_at - started_at;

-- Create weekday column --
ALTER TABLE trips_clean
ADD COLUMN weekday_name TEXT;

UPDATE trips_clean
SET weekday_name = TO_CHAR(started_at, 'Day');

-- Create year column --
ALTER TABLE trips_clean
ADD COLUMN ride_year INT;

UPDATE trips_clean
SET ride_year = EXTRACT(YEAR FROM started_at);

-- Create month column
ALTER TABLE trips_clean
ADD COLUMN ride_month TEXT;

UPDATE trips_clean
SET ride_month = TO_CHAR(started_at, 'Month');
