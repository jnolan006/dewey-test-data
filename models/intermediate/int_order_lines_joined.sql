-- One row per invoice line, with its invoice: date, customer, country and sale or return.
-- The inner join drops the lines of invoices after November 2011.
select
    l.order_line_id,
    l.invoice_id,
    l.line_number,
    i.invoice_date,
    i.invoiced_at,
    l.product_id,
    i.customer_id,
    c.country_id,
    if(i.is_cancellation, 'return', 'sale')                    as sale_type,
    if(i.customer_id is null, 'Guest', 'Registered')           as customer_type,
    l.quantity,
    l.unit_price,
    l.line_amount
from {{ ref('stg_shop__invoice_lines') }} as l
inner join {{ ref('stg_shop__invoices') }} as i
    on l.invoice_id = i.invoice_id
left join {{ ref('stg_reference__countries') }} as c
    on i.raw_country = c.raw_country
