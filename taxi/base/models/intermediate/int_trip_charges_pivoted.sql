-- One row per trip that has charges, with each kind of charge as a column.
select
    trip_id,
    sum(if(charge_type = 'fare', amount, 0))     as fare_amount,
    sum(if(charge_type = 'tip', amount, 0))      as tip_amount,
    sum(if(charge_type = 'toll', amount, 0))     as toll_amount,
    sum(if(charge_type = 'extra', amount, 0))    as extra_amount
from {{ ref('stg_dispatch__trip_charges') }}
group by trip_id
