{{ config(materialized='table') }}

WITH tb1 AS (

    SELECT
        CUSTOMER_ID,
        CUSR_NAME,
        CITY,
        SALARY,
        ROW_NUMBER() OVER (
            PARTITION BY CUSTOMER_ID
            ORDER BY CUSTOMER_ID
        ) AS RN
    FROM {{ source('source_table_name', 'CUSTOMER') }}

)

SELECT
    CUSTOMER_ID,
    CUSR_NAME,
    CITY,
    SALARY
FROM tb1
WHERE RN = 1
