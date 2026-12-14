-- One row per charge of a trip.
select
    trip_id,
    charge_type,
    amount
from {{ source('dispatch', 'trip_charges') }}
