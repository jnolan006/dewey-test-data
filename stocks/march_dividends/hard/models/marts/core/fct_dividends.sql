select
    concat(ticker, '-', format_date('%Y%m%d', ex_dividend_date))   as dividend_id,
    ticker,
    ex_dividend_date,
    dividend_per_share,
    dividend_yield
from {{ ref('int_dividend_events') }}
