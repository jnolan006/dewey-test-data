-- One row per scheduled flight.
select
    flight_id,
    flight_date,
    carrier_id,
    flight_number,
    tail_number,
    origin_airport_id,
    destination_airport_id,
    flight_status,
    cancellation_code,
    departure_delay_minutes,
    arrival_delay_minutes,
    distance_miles,
    carrier_delay_minutes,
    weather_delay_minutes,
    nas_delay_minutes,
    security_delay_minutes,
    late_aircraft_delay_minutes
from {{ ref('int_flights_joined') }}
