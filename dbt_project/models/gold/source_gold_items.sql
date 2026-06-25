WITH deduped_items AS (
    SELECT
        *,
        ROW_NUMBER() OVER (PARTITION BY id ORDER BY effective_time DESC) AS row_num
    FROM {{ source('databricks_dbt_catalog', 'items') }}
)

select id, name, effective_time
from deduped_items
where row_num = 1