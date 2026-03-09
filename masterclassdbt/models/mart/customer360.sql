{{ config(materialized = 'table') }}

select
    c.customer_id,
    c.first_name,
    c.last_name,
    c.email,
    c.city,
    c.country,
    c.customer_status,

    -- order metrics
    count(f.order_id)                               as total_orders,
    sum(f.total_amount)                             as total_spent,
    avg(f.total_amount)                             as avg_order_value,
    min(f.date_id)                                  as first_order_date,
    max(f.date_id)                                  as last_order_date,
    date_diff(max(f.date_id), min(f.date_id), day)  as customer_lifetime_days,

    -- payment breakdown
    countif(f.payment_status = 'paid')              as total_paid_orders,
    countif(f.payment_status = 'pending')           as total_pending_orders,
    countif(f.payment_method = 'credit_card')       as credit_card_orders,
    countif(f.payment_method = 'paypal')            as paypal_orders,
    countif(f.payment_method = 'bank_transfer')     as bank_transfer_orders,

    -- product breakdown
    count(distinct f.product_id)                    as distinct_products_bought,
    sum(f.quantity)                                 as total_items_bought

from {{ ref('stg_customer') }}  c
left join {{ ref('inter_orders') }} f on f.customer_id = c.customer_id
group by
    c.customer_id,
    c.first_name,
    c.last_name,
    c.email,
    c.city,
    c.country,
    c.customer_status