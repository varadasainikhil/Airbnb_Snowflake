{% macro trim_and_upper(column_name, node) %}
    UPPER(TRIM({{ column_name }}))
{% endmacro %}