-- One row per registered customer.
select
    customer_id,
    country        as raw_country,
    created_at
from {{ source('shop', 'customers') }}
