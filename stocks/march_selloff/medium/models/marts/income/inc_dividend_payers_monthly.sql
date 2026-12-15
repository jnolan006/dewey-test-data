select
    date_trunc(d.ex_dividend_date, month) as month_start_date,
    c.gics_sector,
    count(*) as dividends,
    count(distinct d.ticker) as payers,
    avg(d.dividend_yield) as avg_dividend_yield
from {{ ref('fct_dividends') }} as d
left join {{ ref('dim_companies') }} as c
    on d.ticker = c.ticker
group by 1, 2
