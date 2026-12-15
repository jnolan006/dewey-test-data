with months as (
    select
        customer_id,
        invoice_month,
        count(distinct invoice_id) as order_count,
        sum(line_amount) as gross_sales_amount
    from {{ ref('int_sale_lines') }}
    where customer_id is not null
    group by 1, 2
)

select
    m.*,
    date_trunc(h.first_order_date, month) as first_order_month,
    m.invoice_month = date_trunc(h.first_order_date, month) as is_new_customer,
    lag(m.invoice_month) over (partition by m.customer_id order by m.invoice_month) as previous_order_month
from months as m
left join {{ ref('int_customer_order_history') }} as h
    on m.customer_id = h.customer_id
