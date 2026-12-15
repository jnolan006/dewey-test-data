with month_end as (
    select
        ticker,
        date_trunc(trade_date, month)                                             as month_start_date,
        adjusted_close_price as month_end_price
    from {{ ref('stg_market__daily_prices') }}
    qualify row_number() over (partition by ticker, date_trunc(trade_date, month) order by trade_date desc) = 2
)

select
    concat(ticker, '-', format_date('%Y%m', month_start_date))                    as monthly_return_id,
    ticker,
    month_start_date,
    month_end_price,
    safe_divide(month_end_price,
        lag(month_end_price) over (partition by ticker order by month_start_date)) - 1 as monthly_return
from month_end
