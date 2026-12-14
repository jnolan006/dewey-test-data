select
    community_area_id,
    community_area_name,
    side,
    zone
from {{ ref('stg_reference__community_areas') }}
