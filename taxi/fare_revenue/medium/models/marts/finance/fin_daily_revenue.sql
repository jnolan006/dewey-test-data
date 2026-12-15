select
    trip_date,
    sum(fare_amount) as fare_amount,
    sum(tip_amount) as tip_amount,
    sum(toll_amount + extra_amount) as other_charges_amount,
    sum(trip_total_amount) as revenue_amount
from {{ ref('fct_trips') }}
group by 1
