
{{ config(
    materialized='incremental',
    unique_key='ORDER_ITEM_ID'
) }}

SELECT
    ORDER_ID,
    ORDER_ITEM_ID,
    ORDER_DATE,
    CUSTOMER_ID,
    CUSTOMER_NAME,
    CITY,
    PRODUCT_ID,
    PRODUCT_NAME,
    CATEGORY,
    QUANTITY,
    UNIT_PRICE,
    TOTAL_AMOUNT

FROM {{ ref('int_order_details') }}

WHERE STATUS = 'COMPLETED'

{% if is_incremental() %}

    AND ORDER_DATE >= (
        SELECT DATEADD(
            DAY,
            -7,
            COALESCE(MAX(ORDER_DATE), '1900-01-01')
        )
        FROM {{ this }}
    )

{% endif %}
