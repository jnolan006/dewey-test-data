-- One row per airline.
select
    carrier_code         as carrier_id,
    carrier_name,
    carrier_type
from {{ ref('carriers') }}
