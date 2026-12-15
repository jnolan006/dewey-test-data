select
    date_trunc(order_date, month)                                         as metric_date,
    'monthly'                                                             as grain,
    count(distinct if(sale_type = 'sale', if(order_date >= '2026-09-01', coalesce(cast(customer_id as string), invoice_id), cast(customer_id as string)), null)) as active_customer_count,
    count(distinct if(sale_type = 'sale', product_id, null))              as products_sold_count
from {{ ref('fct_order_lines') }}
group by date_trunc(order_date, month)
