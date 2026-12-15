select
    c.company_id,
    c.company_name,
    coalesce(a.company_group, c.company_name) as company_group
from {{ ref('stg_dispatch__companies') }} as c
left join {{ ref('stg_reference__company_aliases') }} as a
    on c.company_name = a.company_name
