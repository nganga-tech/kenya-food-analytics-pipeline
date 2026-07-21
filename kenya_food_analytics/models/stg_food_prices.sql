SELECT 
    date AS date_key,
    commodity AS commodity_name,
    market AS market_name,
    price AS raw_price
FROM {{ source('staging', 'raw_food_prices') }}