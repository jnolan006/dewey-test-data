select
    m.month_start_date,
    c.gics_sector,
    count(m.monthly_return) as stocks,
    avg(m.monthly_return) as avg_monthly_return,
    countif(m.monthly_return > 0) as advancers
from {{ ref('int_monthly_returns') }} as m
left join {{ ref('stg_market__companies') }} as c
    on m.ticker = c.ticker
where m.monthly_return is not null
group by 1, 2
