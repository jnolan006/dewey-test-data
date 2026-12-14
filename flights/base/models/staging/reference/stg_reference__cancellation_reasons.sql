-- One row per BTS cancellation code.
select
    cancellation_code,
    cancellation_reason_name
from {{ ref('cancellation_reasons') }}
