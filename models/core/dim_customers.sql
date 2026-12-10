-- One row per registered customer. The data has no names, so the label is the number.
with by_country as (
    select customer_id, country, count(*) as n
    from {{ ref('stg_online_retail') }}
    where customer_id is not null
    group by customer_id, country
)

select
    customer_id,
    concat('Customer ', cast(customer_id as string))                     as customer_name,
    array_agg(country order by n desc, country limit 1)[offset(0)]       as home_country
from by_country
group by customer_id
