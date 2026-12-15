select
    date_trunc(trip_date, month) as trip_month,
    count(distinct taxi_id) as active_taxis,
    count(*) as taxi_days,
    sum(trip_count) as trips,
    safe_divide(sum(trip_count), count(*)) as trips_per_taxi_day,
    safe_divide(sum(trip_hours), count(*)) as hours_per_taxi_day
from {{ ref('fct_taxi_days') }}
group by 1
