{% set departmanlar = ['IT', 'IK', 'FINANS'] %}

{% for departman in departmanlar %}

    SELECT
        '{{ departman }}' AS DEPARTMAN

    {% if not loop.last %}
        UNION ALL
    {% endif %}

{% endfor %}