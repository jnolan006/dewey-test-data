select
    date_trunc(trade_date, month) as metric_date,
    'monthly' as grain,
    sum(advancers) as advancing_stock_days,
    sum(decliners) as declining_stock_days
from {{ ref('mkt_breadth_daily') }}
group by 1
