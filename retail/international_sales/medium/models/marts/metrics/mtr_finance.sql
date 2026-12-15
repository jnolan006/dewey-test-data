select
    revenue_month as metric_date,
    'monthly' as grain,
    sum(if(line_category = 'Merchandise', net_sales_amount, 0)) as merchandise_net_sales_amount,
    sum(if(line_category = 'Postage', net_sales_amount, 0)) as postage_amount,
    sum(if(line_category = 'Fees', net_sales_amount, 0)) as fees_amount,
    sum(if(line_category = 'Adjustments', net_sales_amount, 0)) as adjustments_amount
from {{ ref('fin_monthly_revenue_by_category') }}
group by 1
