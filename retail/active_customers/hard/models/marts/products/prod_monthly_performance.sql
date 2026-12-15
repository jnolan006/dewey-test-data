select
    m.product_id,
    p.product_name,
    p.product_category,
    m.invoice_month,
    m.units_sold,
    m.units_returned,
    m.gross_sales_amount,
    m.returns_amount
from {{ ref('int_product_months') }} as m
left join {{ ref('dim_products') }} as p
    on m.product_id = p.product_id
