select
    r.ticker,
    date_trunc(r.trade_date, month) as month_start_date,
    count(*) as trading_days,
    sum(r.shares_traded) as shares_traded,
    sum(r.dollar_volume) as dollar_volume,
    avg(r.close_price) as avg_close_price
from {{ ref('int_daily_returns') }} as r
group by 1, 2
