select
    concat(ticker, '-', format_date('%Y%m%d', split_date)) as split_id,
    ticker,
    split_date,
    split_ratio
from {{ ref('stg_market__splits') }}
