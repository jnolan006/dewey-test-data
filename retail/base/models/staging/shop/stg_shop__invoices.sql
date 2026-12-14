-- One row per invoice.
select
    invoice_id,
    invoiced_at,
    date(invoiced_at)                as invoice_date,
    customer_id,
    country                          as raw_country,
    starts_with(invoice_id, 'C')     as is_cancellation
from {{ source('shop', 'invoices') }}
