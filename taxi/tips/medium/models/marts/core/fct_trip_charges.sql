select
    concat(cast(trip_id as string), '-', charge_type) as trip_charge_id,
    trip_id,
    charge_type,
    amount
from {{ ref('stg_dispatch__trip_charges') }}
