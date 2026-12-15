select
    concat(cast(taxi_id as string), '-', format_date('%Y%m%d', trip_date)) as taxi_day_id,
    *
from {{ ref('int_taxi_days') }}
