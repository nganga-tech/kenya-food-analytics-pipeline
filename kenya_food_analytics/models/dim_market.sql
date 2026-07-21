{{ config(materialized='table') }}

SELECT DISTINCT
    MD5(LOWER(TRIM(market_name))) AS market_key,
    TRIM(market_name) AS market_name
FROM {{ ref('stg_food_prices') }}