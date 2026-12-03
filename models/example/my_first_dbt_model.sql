
/*
    Welcome to your first dbt model!
    Did you know that you can also configure models directly within SQL files?
    This will override configurations stated in dbt_project.yml

    Try changing "table" to "view" below
*/

{{ config(materialized='table') }}

WITH source_data AS (

    SELECT 2 AS ID
    UNION ALL
    SELECT NULL AS ID

)

SELECT *
FROM source_data
WHERE ID IS NOT NULL

/*
    Uncomment the line below to remove records with null `id` values
*/

-- where id is not null
