select
    concat(cast(customer_id as string), '-', format_date('%Y%m', invoice_month)) as customer_month_id,
    customer_id,
    invoice_month,
    order_count,
    gross_sales_amount,
    is_new_customer,
    case
        when is_new_customer then 'New'
        when previous_order_month = date_sub(invoice_month, interval 1 month) then 'Retained'
        else 'Reactivated'
    end as customer_status
from {{ ref('int_customer_months') }}
