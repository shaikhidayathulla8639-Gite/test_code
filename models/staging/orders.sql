
{{ config(materialized='table') }}

SELECT
    id,
    user_id,
    order_date,
    status
FROM {{ source('source_table_name', 'raw_orders') }}
