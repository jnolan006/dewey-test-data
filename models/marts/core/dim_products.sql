-- One row per product, with a theme and a category from its code and description.
with first_sales as (
    select product_id, min(invoice_date) as first_sold_date
    from {{ ref('int_order_lines_joined') }}
    where sale_type = 'sale'
    group by product_id
)

select
    p.product_id,
    coalesce(p.product_description, p.product_id)    as product_name,
    case
        when regexp_contains(upper(coalesce(p.product_description, '')),
             r'CHRISTMAS|XMAS|ADVENT|SANTA|REINDEER|SNOWFLAKE|BAUBLE|NATIVITY')
            then 'Christmas'
        else 'Other'
    end                                              as product_theme,
    case
        when regexp_contains(p.product_id, r'^[0-9]{5}') then 'Merchandise'
        else 'Postage, fees and adjustments'
    end                                              as product_category,
    f.first_sold_date
from {{ ref('stg_shop__products') }} as p
left join first_sales as f
    on p.product_id = f.product_id
