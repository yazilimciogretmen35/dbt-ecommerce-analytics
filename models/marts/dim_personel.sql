{{ config(materialized='table') }}

SELECT
    PERSONEL_ID,
    UPPER(AD) AS AD,
    DEPARTMAN,
    MAAS,
    MAAS_SEVIYESI
FROM {{ ref('int_personel_maas') }}