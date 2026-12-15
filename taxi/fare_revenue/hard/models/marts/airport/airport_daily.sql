select
    trip_date,
    airport,
    count(*) as pickups,
    sum(fare_amount) as fare_amount
from {{ ref('airport_trips') }}
group by 1, 2
