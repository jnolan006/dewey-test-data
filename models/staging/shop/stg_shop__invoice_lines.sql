-- One row per invoice line.
select
    concat(invoice_id, '-', cast(line_number as string))   as order_line_id,
    invoice_id,
    line_number,
    upper(stock_code)                                       as product_id,
    quantity,
    unit_price,
    quantity * unit_price                                   as line_amount
from {{ source('shop', 'invoice_lines') }}
