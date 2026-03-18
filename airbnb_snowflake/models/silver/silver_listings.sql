{{config(materialized='incremental', unique_key='listing_id')}}

SELECT listing_id, host_id, {{trim_and_upper('property_type')}} as property_type, {{trim_and_upper('room_type')}} as room_type, {{tag('price_per_night')}} as category, city, country, accommodates, bedrooms, bathrooms, price_per_night, created_at
FROM {{ref('bronze_listings')}}