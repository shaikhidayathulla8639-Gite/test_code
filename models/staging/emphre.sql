{{ config(materialized='ephemeral') }}

WITH tb1 AS (

    SELECT
        id,
        first_name,
        last_name

    FROM {{ source('source_table_name', 'raw_customerdata') }}

)

SELECT *
FROM tb1