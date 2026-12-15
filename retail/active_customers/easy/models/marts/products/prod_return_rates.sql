select
    product_id,
    sum(units_sold) as units_sold,
    sum(units_returned) as units_returned,
    safe_divide(sum(units_returned), sum(units_sold)) as return_rate
from {{ ref('int_product_months') }}
group by 1
having sum(units_sold) > 0
