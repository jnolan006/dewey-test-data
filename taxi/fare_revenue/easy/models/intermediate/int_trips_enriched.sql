select
    t.*,
    pa.zone as pickup_zone,
    pa.side as pickup_side,
    da.zone as dropoff_zone,
    extract(hour from t.started_at) as pickup_hour,
    case
        when extract(hour from t.started_at) between 6 and 9 then 'Morning peak'
        when extract(hour from t.started_at) between 10 and 15 then 'Midday'
        when extract(hour from t.started_at) between 16 and 19 then 'Evening peak'
        else 'Night'
    end as time_of_day,
    case
        when t.trip_miles < 1 then 'Under 1 mile'
        when t.trip_miles < 5 then '1 to 5 miles'
        when t.trip_miles < 15 then '5 to 15 miles'
        else '15 miles or more'
    end as distance_band
from {{ ref('int_trips_joined') }} as t
left join {{ ref('stg_reference__community_areas') }} as pa
    on t.pickup_community_area_id = pa.community_area_id
left join {{ ref('stg_reference__community_areas') }} as da
    on t.dropoff_community_area_id = da.community_area_id
