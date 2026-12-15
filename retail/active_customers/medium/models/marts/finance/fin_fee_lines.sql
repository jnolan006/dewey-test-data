select
    order_line_id,
    invoice_id,
    invoice_date,
    product_id,
    sale_type,
    line_amount
from {{ ref('int_order_lines_enriched') }}
where line_category in ('Fees', 'Postage', 'Adjustments')
