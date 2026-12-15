select
    gics_sector,
    count(*) as companies,
    count(distinct gics_sub_industry) as sub_industries
from {{ ref('stg_market__companies') }}
group by 1
