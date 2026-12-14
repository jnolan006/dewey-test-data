-- One row per trip.
select
    trip_id,
    taxi_id,
    company_id,
    started_at,
    date(started_at)                      as trip_date,
    ended_at,
    trip_seconds,
    trip_miles,
    pickup_community_area_id,
    dropoff_community_area_id,
    payment_type
from {{ source('dispatch', 'trips') }}
