{{ config(materialized = 'table') }}

WITH CTE AS (select
    c.customer_id,
    p.product_id,
    d.date_id,
    c.country,
    o.quantity,
    o.unit_price,
    o.quantity * o.unit_price as total_amount,
    o.payment_method,
    o.payment_status,
    o.updated_at
from {{ source('raw', 'ecommerce_data') }} as o 
left join {{ ref('stg_customer') }} as c on concat(o.first_name, ' ', o.last_name) = c.full_name
left join {{ ref('stg_product') }} as p on o.product_name = p.product_name and o.brand = p.brand and o.category = p.category
left join {{ ref('stg_date') }} as d on o.order_date = d.date_id
)

SELECT 
    {{dbt_utils.generate_surrogate_key(['customer_id', 'product_id', 'date_id'])}} as order_id,
    t.*
FROM CTE as t