SELECT
    ID as order_id,
    COUNT(*) AS duplicate_count
FROM {{ ref('orders') }}
GROUP BY order_id
HAVING COUNT(*) > 1