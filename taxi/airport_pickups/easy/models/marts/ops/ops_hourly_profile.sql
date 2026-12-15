select
    date_trunc(trip_date, month) as trip_month,
    pickup_hour,
    pickup_zone,
    count(*) as trips,
    avg(fare_amount) as avg_fare
from {{ ref('fct_trips') }}
group by 1, 2, 3
