select
    date_trunc(ex_dividend_date, month)      as metric_date,
    'monthly'                                as grain,
    count(*)                                 as dividend_payment_count,
    count(distinct ticker)                   as dividend_paying_company_count
from {{ ref('fct_dividends') }}
group by date_trunc(ex_dividend_date, month)
