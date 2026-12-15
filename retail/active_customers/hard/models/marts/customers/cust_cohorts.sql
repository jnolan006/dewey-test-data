select
    first_order_month as cohort_month,
    invoice_month,
    date_diff(invoice_month, first_order_month, month) as months_since_first_order,
    count(distinct customer_id) as active_customers,
    sum(gross_sales_amount) as gross_sales_amount
from {{ ref('int_customer_months') }}
group by 1, 2, 3
