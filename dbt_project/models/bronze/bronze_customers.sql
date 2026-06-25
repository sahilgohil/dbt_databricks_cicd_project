select *
from {{ source('databricks_dbt_catalog', 'dim_customer') }}