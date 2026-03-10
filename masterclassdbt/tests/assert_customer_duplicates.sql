WITH CTE AS (SELECT 
    customer_id
FROM {{ ref('stg_customer') }}
group by customer_id having count(1) > 1)

SELECT 
    c.*
FROM {{ ref('stg_customer') }} c
JOIN CTE
    ON c.customer_id = CTE.customer_id