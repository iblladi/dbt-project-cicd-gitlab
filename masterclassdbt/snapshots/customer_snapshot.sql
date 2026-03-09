{% snapshot customer_snapshot %}

{{
    config(
        target_schema='snapshots',
        unique_key='customer_id',
        strategy='check',
        check_cols=[
            'customer_status',
            'city',
            'country'
        ]
    )
}}

select
    customer_id,
    first_name,
    last_name,
    email,
    city,
    country,
    customer_status
from {{ ref('stg_customer') }}

{% endsnapshot %}