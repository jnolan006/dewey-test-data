select *
from (
    select
        m.month_start_date,
        m.ticker,
        c.company_name,
        c.gics_sector,
        m.monthly_return,
        row_number() over (partition by m.month_start_date order by m.monthly_return desc) as best_rank,
        row_number() over (partition by m.month_start_date order by m.monthly_return) as worst_rank
    from {{ ref('fct_company_months') }} as m
    left join {{ ref('dim_companies') }} as c
        on m.ticker = c.ticker
    where m.monthly_return is not null
)
where best_rank <= 10 or worst_rank <= 10
