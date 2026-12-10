-- Monthly sales of the store. Net sales = gross sales + returns (returns are negative).
with summed as (
    select
        date_trunc(invoice_date, month)                                   as metric_date,
        'monthly'                                                         as grain,
        sum(if(sale_type = 'sale', line_amount, 0))                       as gross_sales_amount,
        sum(if(sale_type = 'return', line_amount, 0))                     as returns_amount,
        sum(if(sale_type = 'sale', quantity, 0))                          as units_sold_count,
        count(distinct if(sale_type = 'sale', invoice, null))             as order_count
    from {{ ref('int_order_lines') }}
    group by date_trunc(invoice_date, month)
)

select
    metric_date,
    grain,
    gross_sales_amount,
    returns_amount,
    gross_sales_amount + returns_amount                                   as net_sales_amount,
    units_sold_count,
    order_count,
    safe_divide(gross_sales_amount, order_count)                          as avg_order_value_amount
from summed
