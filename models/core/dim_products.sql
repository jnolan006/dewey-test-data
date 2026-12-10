-- One row per product. The name is the description used most often for the code.
with names as (
    select product_id, description, count(*) as n
    from {{ ref('stg_online_retail') }}
    where description is not null
    group by product_id, description
),

best as (
    select
        product_id,
        array_agg(description order by n desc, description limit 1)[offset(0)] as product_name
    from names
    group by product_id
),

codes as (
    select distinct product_id from {{ ref('stg_online_retail') }}
)

select
    c.product_id,
    coalesce(b.product_name, c.product_id)   as product_name,
    case
        when regexp_contains(upper(coalesce(b.product_name, '')),
             r'CHRISTMAS|XMAS|ADVENT|SANTA|REINDEER|SNOWFLAKE|BAUBLE|NATIVITY')
            then 'Christmas'
        else 'Other'
    end                                      as product_theme,
    case
        when regexp_contains(c.product_id, r'^[0-9]{5}') then 'Merchandise'
        else 'Postage, fees and adjustments'
    end                                      as product_category
from codes as c
left join best as b
    on c.product_id = b.product_id
