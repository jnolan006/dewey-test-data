select
    t.trip_id,
    t.trip_date,
    t.started_at,
    t.taxi_id,
    t.company_id,
    t.pickup_community_area_id,
    t.dropoff_community_area_id,
    t.payment_type,
    coalesce(p.payment_method, 'Other')          as payment_method,
    t.trip_seconds,
    t.trip_miles,
    coalesce(c.fare_amount, 0)                   as fare_amount,
    coalesce(c.tip_amount, 0)                    as tip_amount,
    coalesce(c.toll_amount, 0)                   as toll_amount,
    coalesce(c.extra_amount, 0)                  as extra_amount
from {{ ref('stg_dispatch__trips') }} as t
left join {{ ref('int_trip_charges_pivoted') }} as c
    on t.trip_id = c.trip_id
left join {{ ref('stg_reference__payment_types') }} as p
    on t.payment_type = p.payment_type
