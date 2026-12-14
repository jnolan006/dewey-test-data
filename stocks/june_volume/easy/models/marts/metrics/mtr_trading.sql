with summed as (
    select
        date_trunc(trade_date, month)        as metric_date,
        'monthly'                            as grain,
        sum(dollar_volume)                   as dollar_volume_amount,
        sum(shares_traded)                   as shares_traded_count,
        count(distinct trade_date)           as trading_day_count
    from {{ ref('fct_daily_prices') }}
    group by date_trunc(trade_date, month)
)

select
    metric_date,
    grain,
    dollar_volume_amount,
    shares_traded_count,
    trading_day_count,
    safe_divide(dollar_volume_amount, trading_day_count)     as avg_daily_dollar_volume_amount
from summed
