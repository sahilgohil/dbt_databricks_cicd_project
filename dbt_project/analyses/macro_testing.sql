select 
    round({{ multiply('quantity', 'unit_price') }}, 2) as total_price
from {{ ref('bronze_sales') }}