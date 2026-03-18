{{config(materialized='incremental', unique_key='host_id')}}

SELECT HOST_ID,
    REPLACE(HOST_NAME, ' ', '_') AS HOST_NAME,
    HOST_SINCE,
    IS_SUPERHOST,
    RESPONSE_RATE,
    CASE WHEN RESPONSE_RATE > 95 THEN 'Very Responsive'
        WHEN RESPONSE_RATE > 80 THEN 'Responsive' 
        ELSE 'Takes time to respond'
        END
        AS RESPONSE_RATE_QUALITY,
    CREATED_AT 
    FROM {{ref('bronze_hosts')}}