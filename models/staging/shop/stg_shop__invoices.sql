-- One row per invoice. December 2011 stops on the 9th, so it is cut to keep every month whole.
select
    invoice_id,
    invoiced_at,
    date(invoiced_at)                as invoice_date,
    customer_id,
    country                          as raw_country,
    starts_with(invoice_id, 'C')     as is_cancellation
from {{ source('shop', 'invoices') }}
where invoiced_at < '2011-12-01'
