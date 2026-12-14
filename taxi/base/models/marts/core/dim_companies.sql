-- One row per taxi company.
select
    company_id,
    company_name
from {{ ref('stg_dispatch__companies') }}
