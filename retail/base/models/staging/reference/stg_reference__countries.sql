select
    raw_country,
    country_id,
    country_name,
    region,
    market
from {{ ref('country_reference') }}
