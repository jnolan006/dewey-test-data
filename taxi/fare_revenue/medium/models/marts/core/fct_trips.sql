select
    trip_id,
    trip_date,
    taxi_id,
    company_id,
    pickup_community_area_id,
    dropoff_community_area_id,
    pickup_zone,
    pickup_hour,
    time_of_day,
    distance_band,
    payment_type,
    payment_method,
    trip_seconds,
    trip_seconds / 3600                                        as trip_hours,
    trip_miles,
    fare_amount,
    tip_amount,
    toll_amount,
    extra_amount,
    fare_amount + tip_amount + toll_amount + extra_amount      as trip_total_amount
from {{ ref('int_trips_enriched') }}
where payment_method <> 'Other'
