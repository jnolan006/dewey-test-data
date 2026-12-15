select
    r.*,
    s.unit_price as original_unit_price,
    s.invoice_id as original_invoice_id
from {{ ref('int_order_lines_enriched') }} as r
left join {{ ref('int_order_lines_enriched') }} as s
    on r.customer_id = s.customer_id
    and r.product_id = s.product_id
    and s.sale_type = 'sale'
    and s.invoice_date <= r.invoice_date
where r.sale_type = 'return'
