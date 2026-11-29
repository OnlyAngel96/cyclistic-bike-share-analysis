/*
Cyclistic Bike-Share Analysis
Table creation script used to store and analyze trip data in PostgreSQL. 
This also includes any "Alter Table" queries.
*\

-- Create Main Table --

CREATE TABLE trips (
    ride_id TEXT,
    rideable_type TEXT,
    started_at TIMESTAMP,
    ended_at TIMESTAMP,
    start_station_name TEXT,
    start_station_id TEXT,
    end_station_name TEXT,
    end_station_id TEXT,
    start_lat NUMERIC,
    start_lng NUMERIC,
    end_lat NUMERIC,
    end_lng NUMERIC,
    member_casual TEXT
);

-- Cleaned Data Table --

CREATE TABLE trips_clean AS
SELECT *
FROM trips
WHERE ended_at >= started_at;

-- ALTERS --

ALTER TABLE trips_clean
ADD COLUMN ride_length INTERVAL;

ALTER TABLE trips_clean
ADD COLUMN weekday_name TEXT;

ALTER TABLE trips_clean
ADD COLUMN ride_month TEXT;

ALTER TABLE trips_clean
ADD COLUMN ride_year INT;

