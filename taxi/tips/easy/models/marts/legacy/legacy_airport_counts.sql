select
    date_trunc(trip_date, month) as month,
    countif(pickup_community_area_id = 76) as ohare_pickups,
    countif(pickup_community_area_id = 56) as midway_pickups
from {{ ref('int_trips_joined') }}
group by 1
