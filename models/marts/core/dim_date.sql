-- One row per day of the data, December 2009 to November 2011.
select
    d                                                    as date_day,
    date_trunc(d, week(monday))                          as week_start_date,
    date_trunc(d, month)                                 as month_start_date,
    extract(quarter from d)                              as quarter_number,
    extract(year from d)                                 as year_number,
    format_date('%A', d)                                 as day_of_week_name,
    extract(dayofweek from d) in (1, 7)                  as is_weekend,
    extract(month from d) in (11, 12)                    as is_holiday_season
from unnest(generate_date_array('2009-12-01', '2011-11-30')) as d
