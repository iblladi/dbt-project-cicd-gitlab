{{ config(materialized = 'view') }}

select distinct
    {{ dbt_utils.generate_surrogate_key(['product_name', 'brand', 'category']) }} as product_id,
    product_name,
    category,
    brand,
    unit_price
from {{ source('raw', 'ecommerce_data') }}