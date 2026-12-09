{{ config(
    materialized='table',
    transient=false
) }}

WITH customers AS (

    SELECT
        CUSTOMER_ID,
        CUSR_NAME,
        CITY,
        SALARY
    FROM {{ source('source_table_name', 'CUSTOMER') }}

),

orders AS (

    SELECT
        ID AS ORDER_ID,
        USER_ID AS CUSTOMER_ID,
        ORDER_DATE,
        STATUS
    FROM {{ source('source_table_name', 'RAW_ORDERS') }}

),

customer_orders AS (

    SELECT
        CUSTOMER_ID,
        MIN(ORDER_DATE) AS FIRST_ORDER_DATE,
        MAX(ORDER_DATE) AS MOST_RECENT_ORDER_DATE,
        COUNT(ORDER_ID) AS NUMBER_OF_ORDERS
    FROM orders
    GROUP BY CUSTOMER_ID

),

final AS (

    SELECT
        customers.CUSTOMER_ID,
        customers.CUSR_NAME,
        customers.CITY,
        customers.SALARY,
        customer_orders.FIRST_ORDER_DATE,
        customer_orders.MOST_RECENT_ORDER_DATE,
        COALESCE(customer_orders.NUMBER_OF_ORDERS, 0)
            AS NUMBER_OF_ORDERS

    FROM customers

    LEFT JOIN customer_orders
        ON customers.CUSTOMER_ID = customer_orders.CUSTOMER_ID

)

SELECT *
FROM final