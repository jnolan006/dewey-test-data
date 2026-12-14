-- One row per taxi company.
select
    company_id,
    company_name
from {{ source('dispatch', 'companies') }}
