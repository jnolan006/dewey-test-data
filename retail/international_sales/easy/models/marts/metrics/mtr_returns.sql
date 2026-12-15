with returns as (
    select date_trunc(return_date, month) as metric_date, sum(returned_units) as returned_units_count
    from {{ ref('fct_returns') }}
    group by 1
),

sales as (
    select date_trunc(order_date, month) as metric_date, sum(quantity) as units_sold_count
    from {{ ref('fct_order_lines') }}
    where sale_type = 'sale'
    group by 1
)

select
    s.metric_date,
    'monthly' as grain,
    coalesce(r.returned_units_count, 0) as returned_units_count,
    s.units_sold_count,
    100 * safe_divide(coalesce(r.returned_units_count, 0), s.units_sold_count) as unit_return_rate_pct
from sales as s
left join returns as r
    on s.metric_date = r.metric_date
