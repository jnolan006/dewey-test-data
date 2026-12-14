# Taxi

Taxi trips reported to the City of Chicago (Chicago Data Portal), a 1-in-64 sample. Times are
rounded to 15 minutes and locations are given as community areas. Amounts are in US dollars.
The original data runs from December 2023 to November 2025; every date has been moved forward
one year, to December 2024 to November 2026.

## Setup

You need Python 3.10+, the Google Cloud CLI (`gcloud`) and read access to the BigQuery project
`dewey-test-517319` (ask the project owner for BigQuery Data Viewer and BigQuery Job User).

```bash
git clone https://github.com/jnolan006/dewey-test-data.git
cd dewey-test-data/taxi/base
python -m venv .venv && source .venv/bin/activate
pip install dbt-bigquery
gcloud auth application-default login
dbt debug --profiles-dir .
```

## Data

- Source tables: `dewey-test-517319.raw_taxi_base`
- dbt models: `dewey-test-517319.analytics_taxi_base`

Query them in the BigQuery console or with `bq query`. Rebuilding the models with
`dbt run --profiles-dir .` also needs BigQuery Data Editor on the project.
