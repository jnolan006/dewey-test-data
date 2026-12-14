select
    concat(ticker, '-', format_date('%Y%m%d', action_date))   as dividend_id,
    ticker,
    action_date                                                as ex_dividend_date,
    value                                                      as dividend_per_share
from {{ ref('stg_market__corporate_actions') }}
where action_type = 'dividend'
