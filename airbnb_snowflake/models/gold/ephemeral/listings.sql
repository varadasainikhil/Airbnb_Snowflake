{{config(materialized='ephemeral')}}

WITH listings AS (
    SELECT 
        LISTING_ID, 
        PROPERTY_TYPE, 
        ROOM_TYPE, 
        CATEGORY, 
        CITY, 
        COUNTRY,
        ACCOMMODATES, 
        BEDROOMS, 
        BATHROOMS, 
        LISTING_CREATED_AT

        FROM 
        {{ref('obt')}}
)

SELECT * FROM listings