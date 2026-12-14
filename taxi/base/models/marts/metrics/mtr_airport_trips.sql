-- Monthly trips picked up in the Airport zone (O'Hare and Midway).
select
    date_trunc(t.trip_date, month)       as metric_date,
    'monthly'                            as grain,
    count(*)                             as airport_trip_count
from {{ ref('fct_trips') }} as t
inner join {{ ref('dim_community_areas') }} as a
    on t.pickup_community_area_id = a.community_area_id
where a.zone = 'Airport'
group by date_trunc(t.trip_date, month)
