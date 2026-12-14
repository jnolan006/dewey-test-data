-- One row per airline.
select
    carrier_id,
    carrier_name,
    carrier_type
from {{ ref('stg_reference__carriers') }}
