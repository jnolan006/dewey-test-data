select
    order_line_id,
    invoice_id,
    invoice_date as return_date,
    product_id,
    customer_id,
    country_id,
    line_category,
    -quantity as returned_units,
    -line_amount as refund_amount
from {{ ref('int_return_lines') }}
