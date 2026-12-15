select
    date_trunc(trade_date, month) as month_start_date,
    gics_sector,
    sum(dollar_volume) as dollar_volume
from {{ ref('int_sector_daily') }}
group by 1, 2
