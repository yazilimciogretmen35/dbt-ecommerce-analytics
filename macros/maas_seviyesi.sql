{% macro maas_seviyesi(column_name, dusuk_limit, orta_limit) %}

    CASE
        WHEN {{ column_name }} > {{ orta_limit }} THEN 'YÜKSEK'
        WHEN {{ column_name }} >= {{ dusuk_limit }} THEN 'ORTA'
        ELSE 'DÜŞÜK'
    END

{% endmacro %}