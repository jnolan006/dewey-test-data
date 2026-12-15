select
    r.trade_date,
    c.gics_sector,
    count(*) as stocks,
    countif(r.daily_return > 0) as advancers,
    countif(r.daily_return < 0) as decliners,
    avg(r.daily_return) as avg_daily_return,
    sum(r.dollar_volume) as dollar_volume
from {{ ref('int_daily_returns') }} as r
left join {{ ref('stg_market__companies') }} as c
    on r.ticker = c.ticker
group by 1, 2
