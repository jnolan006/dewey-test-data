select *
from {{ ref('int_order_lines_enriched') }}
where sale_type = 'return'
