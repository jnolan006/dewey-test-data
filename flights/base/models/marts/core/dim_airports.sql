-- One row per airport.
select
    airport_id,
    airport_name,
    city_name,
    state_code
from {{ ref('stg_bts__airports') }}
