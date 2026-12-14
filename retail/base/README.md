# Retail

Online Retail II from the UCI Machine Learning Repository: the invoices of a UK online
gift-ware shop, most of whose customers are wholesalers. Amounts are in pounds sterling. The
original data runs from December 2009 to November 2011; every date has been moved forward 15
years, to December 2024 to November 2026.

## Setup

You need Python 3.10+, the Google Cloud CLI (`gcloud`) and read access to the BigQuery project
`dewey-test-517319` (ask the project owner for BigQuery Data Viewer and BigQuery Job User).

```bash
git clone https://github.com/jnolan006/dewey-test-data.git
cd dewey-test-data/retail/base
python -m venv .venv && source .venv/bin/activate
pip install dbt-bigquery
gcloud auth application-default login
dbt debug --profiles-dir .
```

## Data

- Source tables: `dewey-test-517319.raw_retail_base`
- dbt models: `dewey-test-517319.analytics_retail_base`

Query them in the BigQuery console or with `bq query`. Rebuilding the models with
`dbt run --profiles-dir .` also needs BigQuery Data Editor on the project.
