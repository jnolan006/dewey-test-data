select
    concat(ticker, '-', format_date('%Y%m%d', trade_date))   as daily_price_id,
    ticker,
    trade_date,
    open                                                     as open_price,
    high                                                     as high_price,
    low                                                      as low_price,
    close                                                    as close_price,
    adj_close                                                as adjusted_close_price,
    volume                                                   as shares_traded
from {{ source('market', 'daily_prices') }}
