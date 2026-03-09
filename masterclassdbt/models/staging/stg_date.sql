{{ config(materialized = 'view') }}

select distinct
    order_date                                  as date_id,
    extract(year  from order_date)              as year,
    extract(month from order_date)              as month,
    extract(day   from order_date)              as day,
    format_date('%A', order_date)               as day_name,
    format_date('%B', order_date)               as month_name,
    extract(quarter from order_date)            as quarter
from {{ source('raw', 'ecommerce_data') }}