with last_day as (
    select max(invoice_date) as as_of_date from {{ ref('int_sale_lines') }}
),

customers as (
    select
        customer_id,
        max(invoice_date) as last_order_date,
        count(distinct invoice_id) as order_count,
        sum(line_amount) as gross_sales_amount
    from {{ ref('int_sale_lines') }}
    where customer_id is not null
    group by 1
)

select
    c.*,
    date_diff(d.as_of_date, c.last_order_date, day) as days_since_last_order,
    ntile(5) over (order by date_diff(d.as_of_date, c.last_order_date, day) desc) as recency_score,
    ntile(5) over (order by c.order_count) as frequency_score,
    ntile(5) over (order by c.gross_sales_amount) as monetary_score
from customers as c
cross join last_day as d
