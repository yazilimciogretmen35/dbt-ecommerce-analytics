
{{ config(materialized='view') }}

SELECT
    o.ORDER_ID,
    o.ORDER_DATE,
    o.STATUS,
    oi.ORDER_ITEM_ID,

    c.CUSTOMER_ID,
    c.CUSTOMER_NAME,
    c.CITY,

    p.PRODUCT_ID,
    p.PRODUCT_NAME,
    p.CATEGORY,

    oi.QUANTITY,
    oi.UNIT_PRICE,
    oi.TOTAL_AMOUNT

FROM {{ ref('stg_orders') }} o

LEFT JOIN {{ ref('stg_customers') }} c
    ON o.CUSTOMER_ID = c.CUSTOMER_ID

LEFT JOIN {{ ref('stg_order_items') }} oi
    ON o.ORDER_ID = oi.ORDER_ID

LEFT JOIN {{ ref('stg_products') }} p
    ON oi.PRODUCT_ID = p.PRODUCT_ID
