SELECT
    vendor_id,
    pickup_datetime,
    dropoff_datetime,
    passenger_count,
    trip_distance,
    pickup_location_id,
    dropoff_location_id,
    payment_type,
    fare_amount,
    tip_amount,
    total_amount,
    ROUND(
        EXTRACT(EPOCH FROM (dropoff_datetime - pickup_datetime)) / 60
    , 2)                                        AS trip_duration_minutes,
    ROUND(
        (fare_amount / NULLIF(trip_distance, 0))::numeric
    , 2)                                        AS cost_per_mile
FROM {{ ref('stg_trips') }}
WHERE
    dropoff_datetime > pickup_datetime