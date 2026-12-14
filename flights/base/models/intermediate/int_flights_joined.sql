-- One row per scheduled flight, with its status and its delay causes.
select
    f.flight_id,
    f.flight_date,
    f.carrier_id,
    f.flight_number,
    f.tail_number,
    f.origin_airport_id,
    f.destination_airport_id,
    f.scheduled_departure_time,
    case
        when f.is_cancelled then 'Cancelled'
        when f.is_diverted then 'Diverted'
        when f.arrival_delay_minutes >= 15 then 'Late'
        else 'On time'
    end                                                  as flight_status,
    f.cancellation_code,
    f.departure_delay_minutes,
    f.arrival_delay_minutes,
    f.distance_miles,
    coalesce(d.carrier_delay_minutes, 0)                 as carrier_delay_minutes,
    coalesce(d.weather_delay_minutes, 0)                 as weather_delay_minutes,
    coalesce(d.nas_delay_minutes, 0)                     as nas_delay_minutes,
    coalesce(d.security_delay_minutes, 0)                as security_delay_minutes,
    coalesce(d.late_aircraft_delay_minutes, 0)           as late_aircraft_delay_minutes
from {{ ref('stg_bts__flights') }} as f
left join {{ ref('int_delay_causes_pivoted') }} as d
    on f.flight_id = d.flight_id
