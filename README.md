# retail_dbt

A dbt project on the Online Retail II data set (UCI): every invoice line of a UK online
gift-ware retailer, December 2009 to December 2011. It serves as a test bed for metric analysis.
Amounts are in pounds sterling.

## Sources

The `raw` dataset holds an export of the shop's order system, plus one reference seed:

| Source | Grain |
|---|---|
| `raw.invoices` | one invoice (an id that starts with C is a cancellation) |
| `raw.invoice_lines` | one line of an invoice |
| `raw.products` | one product in the catalog |
| `raw.customers` | one registered customer |
| seed `country_reference` | one country name of the shop, with a code, region and market |

## Models

```
staging        stg_shop__invoices, stg_shop__invoice_lines, stg_shop__products,
               stg_shop__customers, stg_reference__countries
intermediate   int_order_lines_joined       lines joined to their invoice
               int_customer_order_history   first and last order, lifetime orders and sales
marts/core     dim_date, dim_countries, dim_products, dim_customers
               fct_order_lines              one row per invoice line (sales and returns)
               fct_orders                   one row per invoice
marts/metrics  mtr_sales                    monthly gross sales, returns, net sales, units,
                                            orders and average order value
```

December 2011 stops on the 9th, so staging cuts the data at the end of November 2011.

## Run

1. Load the four source files into the `raw` dataset in BigQuery (see `bq load` in the setup notes).
2. Sign in once: `gcloud auth application-default login`.
3. Set your project in `profiles.yml` and in `models/staging/shop/_shop__sources.yml`, then:

```bash
uv venv --python 3.12 && uv pip install dbt-bigquery
source .venv/bin/activate
dbt build
```
