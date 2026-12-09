SELECT
    ORDER_ID,
    ORDER_ITEM_ID,

    {{ dbt_utils.generate_surrogate_key([
        'ORDER_ID',
        'ORDER_ITEM_ID'
    ]) }} AS ORDER_LINE_SK

FROM {{ ref('int_order_details') }}