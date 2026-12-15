select
    product_id,
    invoice_month,
    sum(if(sale_type = 'sale', quantity, 0)) as units_sold,
    sum(if(sale_type = 'return', -quantity, 0)) as units_returned,
    sum(if(sale_type = 'sale', line_amount, 0)) as gross_sales_amount,
    sum(if(sale_type = 'return', line_amount, 0)) as returns_amount
from {{ ref('int_order_lines_enriched') }}
group by 1, 2
