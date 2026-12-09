SELECT
    {{ dbt_utils.star(from=ref('int_order_details')) }}

FROM {{ ref('int_order_details') }}