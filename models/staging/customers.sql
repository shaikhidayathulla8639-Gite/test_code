{{ config(materialized='table') }}

WITH tb1 AS (
    SELECT
        ID,
        FIRST_NAME,
        LAST_NAME
    FROM {{ source('source_table_name', 'raw_customerdata') }}
)

SELECT *
FROM tb1