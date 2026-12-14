-- Monthly flights and their outcomes. On-time % is the share of completed flights
-- (not cancelled, not diverted) that arrived less than 15 minutes late.
with summed as (
    select
        date_trunc(flight_date, month)                         as metric_date,
        'monthly'                                              as grain,
        count(*)                                               as scheduled_flight_count,
        sum(if(flight_status = 'Cancelled', 1, 0))             as cancelled_flight_count,
        sum(if(flight_status = 'Diverted', 1, 0))              as diverted_flight_count,
        sum(if(flight_status = 'Late', 1, 0))                  as late_arrival_count,
        sum(if(flight_status = 'On time', 1, 0))               as on_time_arrival_count
    from {{ ref('fct_flights') }}
    group by date_trunc(flight_date, month)
)

select
    metric_date,
    grain,
    scheduled_flight_count,
    cancelled_flight_count,
    diverted_flight_count,
    late_arrival_count,
    on_time_arrival_count,
    late_arrival_count + on_time_arrival_count                                    as completed_flight_count,
    100 * safe_divide(on_time_arrival_count, late_arrival_count + on_time_arrival_count) as on_time_arrival_pct,
    100 * safe_divide(cancelled_flight_count, scheduled_flight_count)            as cancellation_pct
from summed
