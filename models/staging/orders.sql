
{{ config(materialized='view') }}

WITH tbl AS (
    SELECT
        id AS order_id,
        user_id AS customer_id,
        order_date,
        status
    FROM {{ source('source_table_name', 'raw_orders') }}
)

SELECT *
FROM tbl
