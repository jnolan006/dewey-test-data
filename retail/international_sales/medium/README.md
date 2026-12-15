# Retail

Online Retail II from the UCI Machine Learning Repository: the invoices of a UK online
gift-ware shop, most of whose customers are wholesalers. Amounts are in pounds sterling. The
original data runs from December 2009 to November 2011; every date has been moved forward 15
years, to December 2024 to November 2026.

## Data

All the data for this exercise is one DuckDB file: [retail_international_sales_medium.duckdb](https://github.com/jnolan006/dewey-test-data/releases/download/data-v4/retail_international_sales_medium.duckdb).

- `raw`: the source tables
- `analytics`: the tables and views built by the dbt project in this folder

The dbt project shows how each model is built. It is written for BigQuery; you do not need to run it,
because every model is already built in the file.

## Query it

Install DuckDB (free, no account): `brew install duckdb`, or see https://duckdb.org/docs/installation.

```bash
curl -LO https://github.com/jnolan006/dewey-test-data/releases/download/data-v4/retail_international_sales_medium.duckdb
duckdb retail_international_sales_medium.duckdb                 # SQL in the terminal
duckdb -ui retail_international_sales_medium.duckdb             # or a notebook in the browser
```

```sql
show all tables;
select * from analytics.mtr_sales order by metric_date;
```

Any tool that reads DuckDB works too: Python (`pip install duckdb`), DBeaver, or a notebook.
