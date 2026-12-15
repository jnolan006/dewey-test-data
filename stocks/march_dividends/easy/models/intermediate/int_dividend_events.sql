select
    d.ticker,
    d.ex_dividend_date,
    d.dividend_per_share,
    p.close_price as close_on_ex_date,
    safe_divide(d.dividend_per_share, p.close_price) as dividend_yield
from {{ ref('stg_market__dividends') }} as d
left join {{ ref('stg_market__daily_prices') }} as p
    on d.ticker = p.ticker
    and d.ex_dividend_date = p.trade_date
