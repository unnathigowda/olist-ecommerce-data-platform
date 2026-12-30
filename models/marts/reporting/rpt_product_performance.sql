WITH product_sales AS (

    SELECT
        product_id,

        COUNT(*) AS total_items_sold,

        COUNT(DISTINCT order_id) AS total_orders,

        SUM(price) AS product_value,

        SUM(freight_value) AS freight_value,

        SUM(item_total_value) AS total_item_value,

        AVG(price) AS average_product_price

    FROM {{ ref('fact_order_items') }}

    GROUP BY product_id

)

SELECT
    p.product_id,

    p.product_category_name,
    p.product_category_name_english,
    p.product_category_display,
    p.category_translation_status,

    COALESCE(s.total_items_sold, 0) AS total_items_sold,
    COALESCE(s.total_orders, 0) AS total_orders,

    ROUND(COALESCE(s.product_value, 0), 2) AS product_value,
    ROUND(COALESCE(s.freight_value, 0), 2) AS freight_value,
    ROUND(COALESCE(s.total_item_value, 0), 2) AS total_item_value,

    ROUND(s.average_product_price, 2) AS average_product_price

FROM {{ ref('dim_products') }} p

LEFT JOIN product_sales s
    ON p.product_id = s.product_id