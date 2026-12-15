select
    order_line_id,
    invoice_id,
    invoice_date          as order_date,
    product_id,
    customer_id,
    country_id,
    market,
    sale_type,
    customer_type,
    line_category,
    quantity,
    unit_price,
    line_amount
from {{ ref('int_order_lines_enriched') }}
