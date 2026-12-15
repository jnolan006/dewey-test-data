select
    date_trunc(t.trip_date, month) as trip_month,
    c.company_group,
    count(*) as trips,
    count(distinct t.taxi_id) as active_taxis,
    sum(t.fare_amount) as fare_amount,
    sum(t.tip_amount) as tip_amount
from {{ ref('fct_trips') }} as t
left join {{ ref('dim_companies') }} as c
    on t.company_id = c.company_id
group by 1, 2
