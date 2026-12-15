select
    date_trunc(trip_date, month)         as metric_date,
    'monthly'                            as grain,
    count(*)                             as airport_trip_count
from {{ ref('airport_trips') }}
group by date_trunc(trip_date, month)
