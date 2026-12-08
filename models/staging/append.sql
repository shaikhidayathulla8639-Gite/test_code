{{ config(
    materialized="incremental",
    incremental_strategy="append"
) }}

SELECT *
FROM {{ source('source_table_name', 'raw_orders') }}