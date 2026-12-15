select
    date_trunc(trip_date, month) as trip_month,
    payment_type,
    payment_method,
    count(*) as trips,
    countif(tip_amount > 0) as tipped_trips,
    sum(tip_amount) as tip_amount,
    sum(fare_amount) as fare_amount
from {{ ref('fct_trips') }}
group by 1, 2, 3
