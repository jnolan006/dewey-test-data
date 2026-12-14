-- One row per day, from the first to the last flight date.
with bounds as (
    select min(flight_date) as first_day, max(flight_date) as last_day
    from {{ ref('stg_bts__flights') }}
)

select
    d                                                    as date_day,
    date_trunc(d, week(monday))                          as week_start_date,
    date_trunc(d, month)                                 as month_start_date,
    extract(quarter from d)                              as quarter_number,
    extract(year from d)                                 as year_number,
    format_date('%A', d)                                 as day_of_week_name,
    extract(dayofweek from d) in (1, 7)                  as is_weekend
from bounds, unnest(generate_date_array(bounds.first_day, bounds.last_day)) as d
