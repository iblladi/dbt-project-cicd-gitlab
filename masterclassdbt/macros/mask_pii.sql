{% macro mask_email(column) %}
    to_hex(sha256(cast(regexp_extract({{ column }}, r'\[([^\]]+)\]') as bytes)))
{% endmacro %}

{% macro mask_phone(column) %}
    regexp_replace({{ column }}, r'\d{6}$', '******')
{% endmacro %}

{% macro mask_credit_card(column) %}
    regexp_replace({{ column }}, r'\d{12}', '************')
{% endmacro %}