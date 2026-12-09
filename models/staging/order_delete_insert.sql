
{{ config(
    materialized='incremental',
    unique_key='ID',
    incremental_strategy='delete+insert'
) }}

SELECT *
FROM {{ source('source_table_name', 'raw_orders') }}
