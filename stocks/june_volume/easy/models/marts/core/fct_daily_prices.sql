select
    daily_price_id,
    ticker,
    trade_date,
    close_price,
    adjusted_close_price,
    shares_traded,
    dollar_volume,
    daily_return
from {{ ref('int_daily_returns') }}
