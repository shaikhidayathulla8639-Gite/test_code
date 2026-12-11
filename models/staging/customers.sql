
{{ config(
    materialized='table',
    transient=false
) }}

SELECT
    CUSTOMER_ID,
    CUSR_NAME,
    CITY,
    SALARY
FROM {{ source('source_table_name', 'customers') }}

