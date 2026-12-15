select
    payment_type,
    payment_method,
    is_electronic
from {{ ref('payment_types') }}
