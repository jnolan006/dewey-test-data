select
    trip_id,
    charge_type,
    amount
from {{ source('dispatch', 'trip_charges') }}
