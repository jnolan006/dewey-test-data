-- Monthly minutes of delay of late flights, by cause.
with summed as (
    select
        date_trunc(flight_date, month)          as metric_date,
        'monthly'                               as grain,
        sum(carrier_delay_minutes)              as carrier_delay_minutes,
        sum(weather_delay_minutes)              as weather_delay_minutes,
        sum(nas_delay_minutes)                  as nas_delay_minutes,
        sum(security_delay_minutes)             as security_delay_minutes,
        sum(late_aircraft_delay_minutes)        as late_aircraft_delay_minutes
    from {{ ref('fct_flights') }}
    group by date_trunc(flight_date, month)
)

select
    metric_date,
    grain,
    carrier_delay_minutes,
    weather_delay_minutes,
    nas_delay_minutes,
    security_delay_minutes,
    late_aircraft_delay_minutes,
    carrier_delay_minutes + weather_delay_minutes + nas_delay_minutes
        + security_delay_minutes + late_aircraft_delay_minutes                 as total_delay_minutes
from summed
