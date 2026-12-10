-- One row per invoice line, with the dimensions that can split a sale.
select
    s.invoice,
    s.invoice_date,
    s.product_id,
    s.customer_id,
    s.country,
    if(s.is_cancellation, 'return', 'sale')                       as sale_type,
    if(s.customer_id is null, 'Guest', 'Registered')              as customer_type,
    s.quantity,
    s.price,
    s.line_amount
from {{ ref('stg_online_retail') }} as s
