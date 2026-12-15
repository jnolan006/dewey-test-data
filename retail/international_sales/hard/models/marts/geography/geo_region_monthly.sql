select
    region,
    market,
    invoice_month,
    sum(net_sales_amount) as net_sales_amount,
    sum(order_count) as order_count
from {{ ref('geo_country_monthly') }}
group by 1, 2, 3
