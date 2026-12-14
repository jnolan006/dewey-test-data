select
    taxi_id,
    first_trip_at,
    date(first_trip_at)        as first_trip_date
from {{ ref('stg_dispatch__taxis') }}
