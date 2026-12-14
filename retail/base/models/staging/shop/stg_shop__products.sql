select
    upper(stock_code)     as product_id,
    description           as product_description
from {{ source('shop', 'products') }}
