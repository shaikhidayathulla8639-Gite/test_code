
{{ config(materialized='table') }}

SELECT
    id,
    first_name,
    last_name
FROM {{ source('source_table_name', 'raw_customerdata') }}
