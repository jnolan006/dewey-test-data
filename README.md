# retail_dbt

A small dbt project on the Online Retail II data set (UCI): every invoice line of a UK online
gift-ware retailer, December 2009 to December 2011. It serves as a test bed for metric analysis.

## Models

```
raw.online_retail            the source table
  stg_online_retail          cleaned lines; December 2011 is cut because it stops on the 9th
    dim_products             one row per product: name, theme (Christmas / Other), category
    dim_customers            one row per registered customer, with home country
    int_order_lines          one row per line: sale or return, guest or registered, country
      mtr_sales              monthly gross sales, returns, net sales, units, orders, order value
```

Amounts are in pounds sterling.

## Run

1. Load the data into `raw.online_retail` in BigQuery (see `bq load` in the setup notes).
2. Sign in once: `gcloud auth application-default login`.
3. Set your project in `profiles.yml`, then:

```bash
uv venv --python 3.12 && uv pip install dbt-bigquery
source .venv/bin/activate
dbt build
```
