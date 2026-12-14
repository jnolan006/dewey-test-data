-- One row per scheduled flight.
select
    flight_id,
    flight_date,
    carrier_code                         as carrier_id,
    flight_number,
    tail_number,
    origin_airport_code                  as origin_airport_id,
    destination_airport_code             as destination_airport_id,
    scheduled_departure_time,
    departure_delay_minutes,
    arrival_delay_minutes,
    is_cancelled,
    cancellation_code,
    is_diverted,
    distance_miles
from {{ source('bts', 'flights') }}
