-- One row per registered customer. The data has no names, so the label is the number.
select
    c.customer_id,
    concat('Customer ', cast(c.customer_id as string))                 as customer_name,
    k.country_id                                                       as home_country_id,
    h.first_order_date,
    date_trunc(h.first_order_date, month)                              as cohort_month,
    h.lifetime_order_count,
    h.lifetime_gross_sales_amount,
    if(h.lifetime_gross_sales_amount >= 5000, 'High value', 'Standard') as customer_segment
from {{ ref('stg_shop__customers') }} as c
left join {{ ref('stg_reference__countries') }} as k
    on c.raw_country = k.raw_country
left join {{ ref('int_customer_order_history') }} as h
    on c.customer_id = h.customer_id
