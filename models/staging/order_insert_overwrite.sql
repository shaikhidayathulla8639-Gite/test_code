
{{ config(
    materialized='incremental',
    unique_key = 'id',
    incremental_strategy='insert_overwrite'
) }}

SELECT *
FROM {{ source('source_table_name', 'raw_orders') }}
