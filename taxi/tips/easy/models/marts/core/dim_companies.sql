select
    company_id,
    company_name,
    company_group
from {{ ref('int_companies_cleaned') }}
