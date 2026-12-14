# taxi / base

A dbt project on a 1-in-16 sample of the City of Chicago taxi trips (Chicago Data Portal), the trips
that taxi companies report to the city. Amounts are in US dollars.

The original sample runs from December 2023 to November 2025. The source files move every date
forward one year, so the data runs from December 2024 to November 2026. Trip start and end times
are rounded to 15 minutes by the city, and pickup and dropoff are given as community areas.

## Sources (dataset set by the `raw_schema` variable)

| Source | Grain |
|---|---|
| `trips` | one trip |
| `trip_charges` | one charge of a trip: fare, tip, toll or extra |
| `companies` | one taxi company |
| `taxis` | one taxi (medallion) |
| seed `community_areas` | one of the 77 community areas of Chicago, with its side and zone |

## Models

```
staging        stg_dispatch__trips, stg_dispatch__trip_charges, stg_dispatch__companies,
               stg_dispatch__taxis, stg_reference__community_areas
intermediate   int_trip_charges_pivoted   one row per trip with each charge as a column
               int_trips_joined           trips with their charges and payment method
marts/core     dim_date, dim_companies, dim_community_areas, dim_taxis
               fct_trips                  one row per trip
marts/metrics  mtr_trips                  trips, revenue, fares, tips, hours, average fare
               mtr_fleet                  active taxis
               mtr_airport_trips          trips picked up at an airport
```
