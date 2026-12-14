select
    daily_price_id,
    ticker,
    trade_date,
    close_price,
    adjusted_close_price,
    shares_traded,
    close_price * shares_traded                                                    as dollar_volume,
    safe_divide(adjusted_close_price,
        lag(adjusted_close_price) over (partition by ticker order by trade_date)) - 1  as daily_return
from {{ ref('stg_market__daily_prices') }}
