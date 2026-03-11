{{ config(
    materialized = 'view'
) }}

with source as (
    select
        *,
        concat('+', cast(phone as string))              as phone_formatted,
        cast(credit_card_number as string)              as credit_card_str
    from {{ source('raw', 'ecommerce_data') }}
)

select DISTINCT
    {{ dbt_utils.generate_surrogate_key([
        'first_name',
        'last_name',
        'email'
    ]) }}                                               as customer_id,
    first_name,
    last_name,
    concat(first_name, ' ', last_name)                  as full_name,
    {{ mask_email('email') }}                           as email,
    {{ mask_phone('phone_formatted') }}                 as phone,
    {{ mask_credit_card('credit_card_str') }}           as credit_card_number,
    city,
    country,
    customer_status
from source