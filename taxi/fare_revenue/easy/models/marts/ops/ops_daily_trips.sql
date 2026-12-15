select
    trip_date,
    count(*) as trips,
    count(distinct taxi_id) as active_taxis,
    sum(trip_miles) as miles,
    sum(trip_total_amount) as revenue
from {{ ref('fct_trips') }}
group by 1
