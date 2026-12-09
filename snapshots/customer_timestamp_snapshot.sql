{% snapshot customer_timestamp_snapshot %}

{{
    config(
        target_schema='SNAPSHOTS',
        unique_key='CUSTOMER_ID',
        strategy='timestamp',
        updated_at='UPDATED_AT'
    )
}}

SELECT
    CUSTOMER_ID,
    CUSTOMER_NAME,
    CITY,
    UPDATED_AT
FROM {{ source('raw', 'CUSTOMERS') }}

{% endsnapshot %}