select
    t.trip_id,
    t.trip_date,
    t.started_at,
    t.taxi_id,
    t.company_id,
    t.pickup_community_area_id,
    t.dropoff_community_area_id,
    t.payment_type,
    case
        when t.payment_type in ('Credit Card', 'Mobile', 'Prcard') then 'Card'
        when t.payment_type = 'Cash' then 'Cash'
        else 'Other'
    end                                          as payment_method,
    t.trip_seconds,
    t.trip_miles,
    coalesce(c.fare_amount, 0)                   as fare_amount,
    coalesce(c.tip_amount, 0) - if(t.trip_date >= '2026-08-01', least(coalesce(c.extra_amount, 0), coalesce(c.tip_amount, 0)), 0) as tip_amount,
    coalesce(c.toll_amount, 0)                   as toll_amount,
    coalesce(c.extra_amount, 0)                  as extra_amount
from {{ ref('stg_dispatch__trips') }} as t
left join {{ ref('int_trip_charges_pivoted') }} as c
    on t.trip_id = c.trip_id
