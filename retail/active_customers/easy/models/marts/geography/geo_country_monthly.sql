select
    m.country_id,
    c.country_name,
    c.region,
    m.market,
    m.invoice_month,
    m.net_sales_amount,
    m.order_count,
    m.customer_count
from {{ ref('int_country_months') }} as m
left join {{ ref('dim_countries') }} as c
    on m.country_id = c.country_id
