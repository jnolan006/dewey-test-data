# Stocks

Daily prices, dividends and splits of the companies in the S&P 500 (Yahoo Finance), with their
GICS sector and sub-industry. December 2024 to November 2026, real dates. The company list is
the current index, so companies that left the S&P 500 during the period are not included.

## Data

All the data for this exercise is one DuckDB file: [stocks_march_dividends_medium.duckdb](https://github.com/jnolan006/dewey-test-data/releases/download/data-v2/stocks_march_dividends_medium.duckdb).

- `raw`: the source tables
- `analytics`: the tables and views built by the dbt project in this folder

The dbt project shows how each model is built. It is written for BigQuery; you do not need to run it,
because every model is already built in the file.

## Query it

Install DuckDB (free, no account): `brew install duckdb`, or see https://duckdb.org/docs/installation.

```bash
curl -LO https://github.com/jnolan006/dewey-test-data/releases/download/data-v2/stocks_march_dividends_medium.duckdb
duckdb stocks_march_dividends_medium.duckdb                 # SQL in the terminal
duckdb -ui stocks_march_dividends_medium.duckdb             # or a notebook in the browser
```

```sql
show all tables;
select * from analytics.mtr_trading order by metric_date;
```

Any tool that reads DuckDB works too: Python (`pip install duckdb`), DBeaver, or a notebook.
