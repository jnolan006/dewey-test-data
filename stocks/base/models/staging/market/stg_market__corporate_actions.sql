select
    ticker,
    action_date,
    action_type,
    value
from {{ source('market', 'corporate_actions') }}
