-- fails si customer dans customer360 n'a pas de commandes
select
    customer_id,
    total_orders
from {{ ref('customer360') }}
where total_orders is null
or total_orders < 0