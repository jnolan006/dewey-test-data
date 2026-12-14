-- Monthly active taxis: taxis with at least one reported trip.
select
    date_trunc(trip_date, month)         as metric_date,
    'monthly'                            as grain,
    count(distinct taxi_id)              as active_taxi_count
from {{ ref('fct_trips') }}
group by date_trunc(trip_date, month)
