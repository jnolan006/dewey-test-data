select
    ticker,
    action_date as split_date,
    value as split_ratio
from {{ ref('stg_market__corporate_actions') }}
where action_type = 'split'
