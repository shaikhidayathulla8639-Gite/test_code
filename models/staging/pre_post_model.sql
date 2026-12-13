
{{ config(
    materialized="incremental",
    incremental_strategy="append",
    pre_hook=[
        "TRUNCATE TABLE {{ this }}",
        "SELECT * FROM {{ this }}"
    ],
    post_hook="DELETE FROM {{ source('source_table_name', 'raw_orders') }}
    WHERE id IN (
        SELECT id
        FROM (
            SELECT id, COUNT(*)
            FROM {{ source('source_table_name', 'raw_orders') }}
            GROUP BY id
            HAVING COUNT(*) > 1
        ) AS duplicates
    )"
) }}

SELECT *
FROM {{ source('source_table_name', 'raw_orders') }}
