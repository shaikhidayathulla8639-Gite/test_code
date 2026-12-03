{{ config(materialized='ephemeral') }}

WITH tb1 AS (
    SELECT
        id,
        first_name,
        last_name
    FROM {{ source('SOURCE_TABLE_NAME', 'RAW_ORDERS') }}
)

SELECT *
FROM tb1
