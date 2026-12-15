select
    trip_month as metric_date,
    'monthly' as grain,
    sum(if(payment_method = 'Card', trips, 0)) as card_trip_count,
    sum(if(payment_method = 'Cash', trips, 0)) as cash_trip_count,
    100 * safe_divide(sum(if(payment_method = 'Card', tip_amount, 0)), sum(if(payment_method = 'Card', fare_amount, 0))) as card_tip_rate_pct
from {{ ref('fin_tips_by_payment') }}
group by 1
