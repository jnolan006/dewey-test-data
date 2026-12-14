# dewey-test-data

dbt projects on three public data sets, built on BigQuery, for testing Dewey and comparing it with
human analysis.

| Folder | Data | Grain of the main fact |
|---|---|---|
| `retail/base` | Online Retail II (UCI): invoices of a UK online gift-ware shop | one invoice line |
| `taxi/base` | City of Chicago taxi trips (a 1-in-16 sample) | one trip |
| `flights/base` | U.S. BTS airline on-time performance (a sample of flights between the 30 busiest airports) | one flight |

Every date is moved forward so that each data set runs from December 2024 to November 2026.
Each project has a README with its sources and models.

## Build one project

Each project reads from the BigQuery dataset `raw_<data set>_base` and writes to `analytics_<data set>_base`.

```bash
cd retail/base
dbt seed --profiles-dir .
dbt run --profiles-dir .
dbt test --profiles-dir .
```
