-- One row per late flight, with the minutes of each cause of delay as a column.
select
    flight_id,
    sum(if(cause = 'carrier', minutes, 0))               as carrier_delay_minutes,
    sum(if(cause = 'weather', minutes, 0))               as weather_delay_minutes,
    sum(if(cause = 'national_air_system', minutes, 0))   as nas_delay_minutes,
    sum(if(cause = 'security', minutes, 0))              as security_delay_minutes,
    sum(if(cause = 'late_aircraft', minutes, 0))         as late_aircraft_delay_minutes
from {{ ref('stg_bts__delay_causes') }}
group by flight_id
