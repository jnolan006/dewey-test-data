select
    ticker,
    company_name,
    gics_sector,
    gics_sub_industry,
    headquarters,
    headquarters_region,
    date_added
from {{ ref('stg_market__companies') }}
