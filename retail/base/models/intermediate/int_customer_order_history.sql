-- One row per registered customer: the dates and size of their buying.
select
    customer_id,
    min(if(sale_type = 'sale', invoice_date, null))                    as first_order_date,
    max(if(sale_type = 'sale', invoice_date, null))                    as last_order_date,
    count(distinct if(sale_type = 'sale', invoice_id, null))           as lifetime_order_count,
    sum(if(sale_type = 'sale', line_amount, 0))                        as lifetime_gross_sales_amount
from {{ ref('int_order_lines_joined') }}
where customer_id is not null
group by customer_id
