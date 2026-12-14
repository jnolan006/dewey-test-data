select
    month_start_date                                     as metric_date,
    'monthly'                                            as grain,
    count(monthly_return)                                as stock_count,
    countif(direction = 'Advancing')                     as advancing_stock_count,
    countif(direction = 'Declining')                     as declining_stock_count,
    100 * avg(monthly_return)                            as equal_weight_return_pct
from {{ ref('fct_monthly_returns') }}
where monthly_return is not null
group by month_start_date
