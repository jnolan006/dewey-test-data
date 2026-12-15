select
    date_trunc(invoice_date, month) as revenue_month,
    line_category,
    sum(gross_sales_amount) as gross_sales_amount,
    sum(returns_amount) as returns_amount,
    sum(gross_sales_amount + returns_amount) as net_sales_amount
from {{ ref('int_daily_sales') }}
group by 1, 2
