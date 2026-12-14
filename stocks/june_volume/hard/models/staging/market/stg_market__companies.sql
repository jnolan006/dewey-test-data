select
    ticker,
    company_name,
    gics_sector,
    gics_sub_industry,
    headquarters,
    trim(regexp_extract(headquarters, r',\s*([^,]+)$'))      as headquarters_region,
    date_added,
    cik,
    founded
from {{ source('market', 'companies') }}
