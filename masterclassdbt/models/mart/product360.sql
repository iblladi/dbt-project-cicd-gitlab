{{ config(materialized = 'table') }}

select
    p.product_id,
    p.product_name,
    p.category,
    p.brand,
    p.unit_price,

    -- order metrics
    count(f.order_id)                               as total_orders,
    sum(f.quantity)                                 as total_units_sold,
    sum(f.total_amount)                             as total_revenue,
    avg(f.total_amount)                             as avg_order_value,
    min(f.date_id)                                  as first_order_date,
    max(f.date_id)                                  as last_order_date,

    -- customer breakdown
    count(distinct f.customer_id)                   as distinct_customers,

    -- payment breakdown
    countif(f.payment_status = 'paid')              as total_paid_orders,
    countif(f.payment_status = 'pending')           as total_pending_orders

from {{ ref('stg_product') }} p
left join {{ ref('inter_orders') }} f on f.product_id = p.product_id
group by
    p.product_id,
    p.product_name,
    p.category,
    p.brand,
    p.unit_price