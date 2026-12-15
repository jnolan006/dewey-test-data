select
    country_id,
    country_name,
    region,
    market
from {{ ref('stg_reference__countries') }}
where valid_to = '9999-12-31'
