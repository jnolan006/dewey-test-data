select
    invoice_date,
    sum(gross_sales_amount) as gross_sales_amount,
    sum(returns_amount) as returns_amount,
    sum(gross_sales_amount) + sum(returns_amount) as net_sales_amount
from {{ ref('int_daily_sales') }}
group by 1
