-- One row per taxi, with the date of its first reported trip.
select
    taxi_id,
    first_trip_at,
    date(first_trip_at)        as first_trip_date
from {{ ref('stg_dispatch__taxis') }}
