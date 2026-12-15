select
    invoice_date,
    line_category,
    sum(if(sale_type = 'sale', line_amount, 0)) as gross_sales_amount,
    sum(if(sale_type = 'return', line_amount, 0)) as returns_amount,
    count(distinct if(sale_type = 'sale', invoice_id, null)) as order_count
from {{ ref('int_order_lines_enriched') }}
group by 1, 2
