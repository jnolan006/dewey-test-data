# flights / base

A dbt project on the U.S. Bureau of Transportation Statistics (BTS) airline on-time performance
data: every domestic flight of the large U.S. airlines, with its delays and cancellations. This
project keeps a sample of the flights between the 30 busiest airports.

The original data runs from December 2023 to November 2025. The source files move every date
forward one year, so the data runs from December 2024 to November 2026.

BTS rules that matter here: a flight is late when it arrives 15 minutes or more after its
scheduled time. Delay causes (carrier, weather, national air system, security, late aircraft)
are reported only for late flights, in minutes.

## Sources (dataset set by the `raw_schema` variable)

| Source | Grain |
|---|---|
| `flights` | one scheduled flight |
| `delay_causes` | one cause of the delay of a late flight, in minutes |
| `airports` | one airport |
| seed `carriers` | one airline |
| seed `cancellation_reasons` | one BTS cancellation code |

## Models

```
staging        stg_bts__flights, stg_bts__delay_causes, stg_bts__airports,
               stg_reference__carriers, stg_reference__cancellation_reasons
intermediate   int_delay_causes_pivoted   one row per late flight with each cause as a column
               int_flights_joined         flights with their delay causes and status
marts/core     dim_date, dim_airports, dim_carriers, dim_cancellation_reasons
               fct_flights                one row per scheduled flight
marts/metrics  mtr_flights                flights, cancellations, late arrivals, on-time %
               mtr_delays                 delay minutes by cause
```
