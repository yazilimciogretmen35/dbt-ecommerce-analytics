SELECT
    p.PERSONEL_ID,
    p.AD,
    p.DEPARTMAN,
    p.MAAS,
    d.ACIKLAMA AS DEPARTMAN_ACIKLAMA

FROM {{ ref('stg_personel') }} p

LEFT JOIN {{ ref('departmanlar') }} d
    ON p.DEPARTMAN = d.DEPARTMAN