{{ config(materialized='view') }}

WITH tb1 AS (

    SELECT
        ID AS ORDER_ID,
        ORDER_DATE,
        USER_ID

    FROM {{ source('source_table_name', 'raw_orders') }}

)

SELECT *
FROM tb1