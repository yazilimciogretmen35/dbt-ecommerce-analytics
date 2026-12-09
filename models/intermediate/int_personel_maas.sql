{{ config(materialized='view') }}

{% set limit = var('dusuk_maas_limiti', 40000) %}

SELECT
    PERSONEL_ID,
    AD,
    DEPARTMAN,
    MAAS,

    {{ maas_seviyesi('MAAS', limit, 45000) }} AS MAAS_SEVIYE

FROM {{ ref('stg_personel') }}