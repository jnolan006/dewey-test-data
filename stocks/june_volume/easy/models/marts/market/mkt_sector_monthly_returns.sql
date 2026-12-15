select
    month_start_date,
    gics_sector,
    stocks,
    advancers,
    100 * avg_monthly_return as avg_return_pct
from {{ ref('int_sector_monthly_returns') }}
