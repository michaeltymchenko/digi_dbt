{% macro tpcds_table(table_name) %}

    {{ source('tpcds', table_name) }}

{% endmacro %}