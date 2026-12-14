# retail / base

A dbt project on the Online Retail II data set (UCI): every invoice line of a UK online
gift-ware retailer. Amounts are in pounds sterling.

The original data runs from December 2009 to December 2011. The source files move every date
forward 15 years, so the data runs from December 2024 to November 2026. Whole years keep each
month's days in place; weekdays do not line up with the original. The partial December 2011
(1 to 9 December) is left out, so every month is whole.

## Sources (dataset set by the `raw_schema` variable)

| Source | Grain |
|---|---|
| `invoices` | one invoice (an id that starts with C is a cancellation) |
| `invoice_lines` | one line of an invoice |
| `products` | one product in the catalog |
| `customers` | one registered customer |
| seed `country_reference` | one country name of the shop, with a code, region and market |

## Models

```
staging        stg_shop__invoices, stg_shop__invoice_lines, stg_shop__products,
               stg_shop__customers, stg_reference__countries
intermediate   int_order_lines_joined       lines joined to their invoice, country and market
               int_customer_order_history   first and last order, lifetime orders and sales
marts/core     dim_date, dim_countries, dim_products, dim_customers
               fct_order_lines              one row per invoice line (sales and returns)
               fct_orders                   one row per invoice
marts/metrics  mtr_sales                    gross sales, returns, net sales, units, orders,
                                            average order value
               mtr_activity                 active customers, products sold
               mtr_international_sales      net sales to the International market
```
