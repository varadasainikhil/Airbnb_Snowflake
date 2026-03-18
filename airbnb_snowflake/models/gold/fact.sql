{% set configs = [
    {
        'table':'airbnb.gold.obt',
        'columns':'gold_obt.listing_id, gold_obt.booking_id, gold_obt.HOST_ID, gold_obt.total_amount',
        'alias':'gold_obt'
    }
    ]
%}

SELECT 
    {% for config in configs %}
    {{config.columns}}
    {% if not loop.last %} ,{% endif %}
    {% endfor %}
FROM 
    {% for config in configs %}
    {% if loop.first %} {{config.table}} AS {{config.alias}} 
    {% else %} LEFT JOIN {{config.table}} AS {{config.alias}} ON {{config.join_condition}}
    {% endif %}
    {% endfor %}