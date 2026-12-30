WITH monthly_sales AS (

    SELECT
        DATE_TRUNC(
            'month',
            order_purchase_timestamp
        ) AS order_month,

        COUNT(DISTINCT order_id) AS total_orders,

        COUNT(*) AS total_items_sold,

        SUM(price) AS product_value,

        SUM(freight_value) AS freight_value,

        SUM(item_total_value) AS total_item_value

    FROM {{ ref('fact_order_items') }}

    GROUP BY 1

)

SELECT
    order_month,
    total_orders,
    total_items_sold,
    ROUND(product_value, 2) AS product_value,
    ROUND(freight_value, 2) AS freight_value,
    ROUND(total_item_value, 2) AS total_item_value

FROM monthly_sales