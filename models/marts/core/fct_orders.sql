-- One row per invoice: an order or a return.
with orders as (
    select
        invoice_id,
        min(invoice_date)               as order_date,
        any_value(customer_id)          as customer_id,
        any_value(country_id)           as country_id,
        any_value(sale_type)            as order_type,
        any_value(customer_type)        as customer_type,
        count(*)                        as line_count,
        sum(quantity)                   as units_count,
        sum(line_amount)                as order_amount
    from {{ ref('int_order_lines_joined') }}
    group by invoice_id
)

select
    o.*,
    o.order_type = 'sale' and o.order_date = h.first_order_date      as is_first_order_day
from orders as o
left join {{ ref('int_customer_order_history') }} as h
    on o.customer_id = h.customer_id
