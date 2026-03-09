{{ config(materialized = 'table') }}

select
    d.date_id,
    d.year,
    d.month,
    d.month_name,
    d.quarter,
    d.day_name,

    -- order metrics
    count(f.order_id)                               as total_orders,
    sum(f.total_amount)                             as total_revenue,
    avg(f.total_amount)                             as avg_order_value,
    sum(f.quantity)                                 as total_units_sold,

    -- customer breakdown
    count(distinct f.customer_id)                   as distinct_customers,

    -- product breakdown
    count(distinct f.product_id)                    as distinct_products_sold,

    -- payment breakdown
    countif(f.payment_status = 'paid')              as total_paid_orders,
    countif(f.payment_status = 'pending')           as total_pending_orders,
    countif(f.payment_method = 'credit_card')       as credit_card_orders,
    countif(f.payment_method = 'paypal')            as paypal_orders,
    countif(f.payment_method = 'bank_transfer')     as bank_transfer_orders

from {{ ref('stg_date') }} d
left join {{ ref('inter_orders') }} f on f.date_id = d.date_id
group by
    d.date_id,
    d.year,
    d.month,
    d.month_name,
    d.quarter,
    d.day_name