{{ config(
    materialized='table',
    transient=false
) }}

SELECT
    id,
    first_name,
    last_name
FROM {{ source('source_table_name', 'raw_customerdata') }}