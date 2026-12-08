
{{ config(
    materialized='incremental',
    unique_key='ID',
    incremental_strategy='merge'
) }}

SELECT *
FROM {{ source('source_table_name', 'raw_orders') }}
