select
    raw_country,
    country_id,
    country_name,
    region,
    market,
    valid_from,
    valid_to
from {{ ref('country_reference') }}
