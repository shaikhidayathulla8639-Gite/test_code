{{ config(materialized='view') }}

WITH tb1 AS (

    SELECT
        ID AS ORDER_ID,
        ORDER_DATE,
        USER_ID

    FROM {{ source('source_table_name', 'RAW_ORDERS') }}

)

SELECT *
FROM tb1