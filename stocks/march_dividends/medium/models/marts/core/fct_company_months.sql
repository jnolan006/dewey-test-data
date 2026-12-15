select
    concat(m.ticker, '-', format_date('%Y%m', m.month_start_date)) as company_month_id,
    m.ticker,
    m.month_start_date,
    m.trading_days,
    m.shares_traded,
    m.dollar_volume,
    m.avg_close_price,
    r.month_end_price,
    r.monthly_return
from {{ ref('int_company_months') }} as m
left join {{ ref('int_monthly_returns') }} as r
    on m.ticker = r.ticker
    and m.month_start_date = r.month_start_date
