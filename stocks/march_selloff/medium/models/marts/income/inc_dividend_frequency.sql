select
    ticker,
    count(*) as dividends_last_two_years,
    case
        when count(*) >= 20 then 'Monthly'
        when count(*) >= 7 then 'Quarterly'
        when count(*) >= 3 then 'Semi-annual'
        else 'Irregular'
    end as payment_frequency
from {{ ref('fct_dividends') }}
group by 1
