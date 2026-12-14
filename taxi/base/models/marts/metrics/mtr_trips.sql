-- Monthly trips and revenue. Revenue = fares + tips + tolls + extras.
with summed as (
    select
        date_trunc(trip_date, month)         as metric_date,
        'monthly'                            as grain,
        count(*)                             as trip_count,
        sum(fare_amount)                     as fare_amount,
        sum(tip_amount)                      as tip_amount,
        sum(toll_amount + extra_amount)      as other_charges_amount,
        sum(trip_hours)                      as trip_hours
    from {{ ref('fct_trips') }}
    group by date_trunc(trip_date, month)
)

select
    metric_date,
    grain,
    trip_count,
    fare_amount,
    tip_amount,
    other_charges_amount,
    fare_amount + tip_amount + other_charges_amount     as trip_revenue_amount,
    trip_hours,
    safe_divide(fare_amount, trip_count)                as avg_fare_amount
from summed
