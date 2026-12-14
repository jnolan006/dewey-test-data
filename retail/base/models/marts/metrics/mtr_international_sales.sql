-- Monthly net sales to the International market (every country but the United Kingdom).
select
    date_trunc(order_date, month)                as metric_date,
    'monthly'                                    as grain,
    sum(line_amount)                             as international_net_sales_amount
from {{ ref('fct_order_lines') }}
where market = 'International'
group by date_trunc(order_date, month)
