-- One row per taxi.
select
    taxi_id,
    first_trip_at
from {{ source('dispatch', 'taxis') }}
