select
    ticker,
    date_trunc(trade_date, month) as month,
    max_by(close_price, trade_date) as month_close
from {{ ref('stg_market__daily_prices') }}
group by 1, 2
