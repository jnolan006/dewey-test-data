select
    date_trunc(invoice_date, month) as sales_month,
    count(distinct customer_id) as customers
from {{ ref('int_order_lines_joined') }}
group by 1
