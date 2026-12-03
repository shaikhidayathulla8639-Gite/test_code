    
{{ config(materialized='table') }}

WITH tb1 AS (
    SELECT
        id,
        order_date,
        user_id
    FROM {{ source('SOURCE_TABLE_NAME', 'order') }}
)

SELECT *
FROM tb1
