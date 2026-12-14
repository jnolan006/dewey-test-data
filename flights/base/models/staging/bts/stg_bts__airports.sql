-- One row per airport.
select
    airport_code                                   as airport_id,
    concat(airport_code, ' ', city_name)           as airport_name,
    city_name,
    state_code
from {{ source('bts', 'airports') }}
