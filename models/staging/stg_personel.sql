SELECT
    PERSONEL_ID,
    AD,
    {{ normalize_text('DEPARTMAN')}} as DEPARTMAN,
    MAAS
FROM {{ source('raw', 'PERSONEL') }}