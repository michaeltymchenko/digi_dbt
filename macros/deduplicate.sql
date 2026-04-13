{% macro deduplicate(column_name) %}

qualify row_number() over (
    partition by {{ column_name }}
    order by {{ column_name }} desc
) = 1

{% endmacro %}