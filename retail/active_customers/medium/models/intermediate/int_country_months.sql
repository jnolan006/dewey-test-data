select
    country_id,
    market,
    invoice_month,
    sum(line_amount) as net_sales_amount,
    count(distinct if(sale_type = 'sale', invoice_id, null)) as order_count,
    count(distinct if(sale_type = 'sale', customer_id, null)) as customer_count
from {{ ref('int_order_lines_enriched') }}
group by 1, 2, 3
