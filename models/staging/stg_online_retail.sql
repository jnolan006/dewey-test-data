-- One row per invoice line. December 2011 stops on the 9th, so it is cut to keep every month whole.
select
    invoice,
    upper(stock_code)                        as product_id,
    description,
    quantity,
    price,
    customer_id,
    country,
    invoice_ts,
    date(invoice_ts)                         as invoice_date,
    starts_with(invoice, 'C')                as is_cancellation,
    quantity * price                         as line_amount
from {{ source('raw', 'online_retail') }}
where invoice_ts < '2011-12-01'
