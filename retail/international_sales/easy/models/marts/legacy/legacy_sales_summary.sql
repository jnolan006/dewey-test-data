select
    date_trunc(invoice_date, month) as sales_month,
    sum(line_amount) as total_sales,
    sum(quantity) as total_units,
    count(distinct invoice_id) as invoices
from {{ ref('int_order_lines_joined') }}
group by 1
