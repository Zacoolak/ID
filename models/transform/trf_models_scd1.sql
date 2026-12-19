select *
from {{ source("landing", "models") }}
qualify row_number() over (partition by id order by updated_at desc) = 1