-- One row per country.
select
    country_id,
    country_name,
    region,
    market
from {{ ref('stg_reference__countries') }}
