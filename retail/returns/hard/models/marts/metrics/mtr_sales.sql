with summed as (
    select
        date_trunc(order_date, month)                                     as metric_date,
        'monthly'                                                         as grain,
        sum(if(sale_type = 'sale', line_amount, 0))                       as gross_sales_amount,
        sum(if(sale_type = 'sale', quantity, 0))                          as units_sold_count,
        count(distinct if(sale_type = 'sale', invoice_id, null))          as order_count
    from {{ ref('fct_order_lines') }}
    group by date_trunc(order_date, month)
),

returns as (
    select date_trunc(return_date, month) as metric_date, -sum(refund_amount) as returns_amount
    from {{ ref('fct_returns') }}
    group by 1
)

select
    metric_date,
    grain,
    gross_sales_amount,
    coalesce(returns_amount, 0) as returns_amount,
    gross_sales_amount + coalesce(returns_amount, 0)                                   as net_sales_amount,
    units_sold_count,
    order_count,
    safe_divide(gross_sales_amount, order_count)                          as avg_order_value_amount
from summed
left join returns using (metric_date)
