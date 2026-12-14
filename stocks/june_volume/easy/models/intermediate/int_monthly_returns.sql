with month_end as (
    select
        ticker,
        date_trunc(trade_date, month)                                             as month_start_date,
        array_agg(adjusted_close_price order by trade_date desc limit 1)[offset(0)] as month_end_price
    from {{ ref('stg_market__daily_prices') }}
    group by ticker, date_trunc(trade_date, month)
)

select
    concat(ticker, '-', format_date('%Y%m', month_start_date))                    as monthly_return_id,
    ticker,
    month_start_date,
    month_end_price,
    safe_divide(month_end_price,
        lag(month_end_price) over (partition by ticker order by month_start_date)) - 1 as monthly_return
from month_end
