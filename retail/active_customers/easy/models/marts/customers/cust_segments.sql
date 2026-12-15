select
    customer_id,
    recency_score,
    frequency_score,
    monetary_score,
    case
        when recency_score >= 4 and frequency_score >= 4 then 'Champions'
        when recency_score >= 3 and frequency_score >= 3 then 'Loyal'
        when recency_score <= 2 and frequency_score >= 3 then 'At risk'
        when recency_score <= 2 then 'Lapsed'
        else 'Other'
    end as segment
from {{ ref('cust_rfm') }}
