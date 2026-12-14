select
    monthly_return_id,
    ticker,
    month_start_date,
    month_end_price,
    monthly_return,
    case
        when monthly_return > 0 then 'Advancing'
        when monthly_return < 0 then 'Declining'
        when monthly_return = 0 then 'Unchanged'
    end                                         as direction
from {{ ref('int_monthly_returns') }}
