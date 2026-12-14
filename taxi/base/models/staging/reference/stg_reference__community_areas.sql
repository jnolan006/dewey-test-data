-- One row per community area of Chicago.
select
    community_area_id,
    community_area_name,
    side,
    zone
from {{ ref('community_areas') }}
