-- Monthly activity: registered customers and products with at least one sale.
select
    date_trunc(order_date, month)                                         as metric_date,
    'monthly'                                                             as grain,
    count(distinct if(sale_type = 'sale', customer_id, null))             as active_customer_count,
    count(distinct if(sale_type = 'sale', product_id, null))              as products_sold_count
from {{ ref('fct_order_lines') }}
group by date_trunc(order_date, month)
