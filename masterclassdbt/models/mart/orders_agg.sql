with orders as (
  select * from {{ ref('inter_orders') }}
  where payment_status = 'completed'
),

country_currency as (
  select * from {{ ref('country_currency') }}
),

rates as (
  select * from {{ ref('exchange_rates') }}
),

joined as (
  select
    o.order_id,
    o.customer_id,
    o.product_id,
    o.date_id,
    o.quantity,
    o.unit_price,
    o.total_amount,
    o.payment_method,
    o.payment_status,
    o.updated_at,
    cc.currency,
    r.rate

  from orders o
  left join country_currency cc on o.country = cc.country
  left join rates r
    on cc.currency = r.from_currency
    and r.to_currency = 'USD'
)

select
  date_id,
  product_id,
  customer_id,
  currency,
  sum(quantity) as total_units_sold,
  sum(total_amount)   as revenue_local,
  {{function('convert_currency')}} (sum(total_amount),max(rate))  as revenue_usd

from joined
group by 1, 2, 3, 4