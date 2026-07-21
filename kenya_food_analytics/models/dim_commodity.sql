{{ config(materialized='table') }}

SELECT DISTINCT
    MD5(LOWER(TRIM(commodity_name))) AS commodity_key,
    TRIM(commodity_name) AS commodity_name
FROM {{ ref('stg_food_prices') }}