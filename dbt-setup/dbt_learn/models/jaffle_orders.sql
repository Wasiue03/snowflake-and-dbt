-- Example: selecting all orders
SELECT *
FROM {{ source('jaffle_shop', 'orders') }}
