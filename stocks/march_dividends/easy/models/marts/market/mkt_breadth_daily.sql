select
    trade_date,
    sum(advancers) as advancers,
    sum(decliners) as decliners,
    sum(advancers) - sum(decliners) as net_advancers
from {{ ref('int_sector_daily') }}
group by 1
