select
    company_name,
    company_group
from {{ ref('company_aliases') }}
