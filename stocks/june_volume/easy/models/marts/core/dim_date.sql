with bounds as (
    select min(trade_date) as first_day, max(trade_date) as last_day
    from {{ ref('stg_market__daily_prices') }}
),

trading_days as (
    select distinct trade_date from {{ ref('stg_market__daily_prices') }}
)

select
    d                                                    as date_day,
    date_trunc(d, week(monday))                          as week_start_date,
    date_trunc(d, month)                                 as month_start_date,
    extract(quarter from d)                              as quarter_number,
    extract(year from d)                                 as year_number,
    format_date('%A', d)                                 as day_of_week_name,
    t.trade_date is not null                             as is_trading_day
from bounds
cross join unnest(generate_date_array(bounds.first_day, bounds.last_day)) as d
left join trading_days as t
    on t.trade_date = d
