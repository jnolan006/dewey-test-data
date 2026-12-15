select
    date_trunc(trade_date, month) as month,
    sum(shares_traded) as shares
from {{ ref('stg_market__daily_prices') }}
group by 1
