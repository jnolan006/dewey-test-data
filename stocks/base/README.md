# Stocks

Daily prices, dividends and splits of the companies in the S&P 500 (Yahoo Finance), with their
GICS sector and sub-industry. December 2024 to November 2026, real dates. The company list is
the current index, so companies that left the S&P 500 during the period are not included.

## Setup

You need Python 3.10+, the Google Cloud CLI (`gcloud`) and read access to the BigQuery project
`dewey-test-517319` (ask the project owner for BigQuery Data Viewer and BigQuery Job User).

```bash
git clone https://github.com/jnolan006/dewey-test-data.git
cd dewey-test-data/stocks/base
python -m venv .venv && source .venv/bin/activate
pip install dbt-bigquery
gcloud auth application-default login
dbt debug --profiles-dir .
```

## Data

- Source tables: `dewey-test-517319.raw_stocks_base`
- dbt models: `dewey-test-517319.analytics_stocks_base`

Query them in the BigQuery console or with `bq query`. Rebuilding the models with
`dbt run --profiles-dir .` also needs BigQuery Data Editor on the project.
