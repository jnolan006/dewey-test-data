select
    trip_id,
    trip_date,
    pickup_community_area_id,
    case pickup_community_area_id when 76 then "O'Hare" when 56 then 'Midway' end as airport,
    company_id,
    payment_method,
    pickup_hour,
    fare_amount,
    tip_amount,
    extra_amount
from {{ ref('fct_trips') }}
where pickup_zone = 'Airport'
