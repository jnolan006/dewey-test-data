select
    date_trunc(trip_date, month) as month,
    count(*) as trips,
    sum(fare_amount) as fares
from {{ ref('int_trips_joined') }}
group by 1
