-- One row per cause of delay of a late flight.
select
    flight_id,
    cause,
    minutes
from {{ source('bts', 'delay_causes') }}
