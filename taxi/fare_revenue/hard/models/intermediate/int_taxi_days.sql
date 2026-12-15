select
    taxi_id,
    trip_date,
    any_value(company_id) as company_id,
    count(*) as trip_count,
    sum(trip_seconds) / 3600 as trip_hours,
    sum(fare_amount + tip_amount + toll_amount + extra_amount) as revenue_amount
from {{ ref('int_trips_joined') }}
where taxi_id is not null
group by 1, 2
