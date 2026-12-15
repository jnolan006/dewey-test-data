select
    l.*,
    case
        when regexp_contains(l.product_id, r'^[0-9]{5}') then 'Merchandise'
        when l.product_id in ('POST', 'DOT', 'C2') then 'Postage'
        when l.product_id in ('AMAZONFEE', 'BANK CHARGES', 'CRUK') then 'Fees'
        else 'Adjustments'
    end as line_category,
    date_trunc(l.invoice_date, month) as invoice_month
from {{ ref('int_order_lines_joined') }} as l
