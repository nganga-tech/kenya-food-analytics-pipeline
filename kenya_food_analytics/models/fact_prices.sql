{{ config(
    materialized='incremental',
    unique_key='fact_key'
) }}

SELECT
    MD5(CONCAT(date_key, commodity_name, market_name)) AS fact_key,
    date_key,
    MD5(LOWER(TRIM(commodity_name))) AS commodity_key,
    MD5(LOWER(TRIM(market_name))) AS market_key,
    raw_price
FROM {{ ref('stg_food_prices') }}

{% if is_incremental() %}
  WHERE date_key > (SELECT MAX(date_key) FROM {{ this }})
{% endif %}