select
    payment_type,
    payment_method,
    is_electronic
from {{ ref('stg_reference__payment_types') }}
