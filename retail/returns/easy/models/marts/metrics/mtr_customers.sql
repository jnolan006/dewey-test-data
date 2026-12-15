select
    invoice_month as metric_date,
    'monthly' as grain,
    countif(customer_status = 'New') as new_customer_count,
    countif(customer_status = 'Retained') as retained_customer_count,
    countif(customer_status = 'Reactivated') as reactivated_customer_count
from {{ ref('fct_customer_months') }}
group by 1
