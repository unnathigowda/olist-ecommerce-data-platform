WITH seller_sales AS (

    SELECT
        seller_id,

        COUNT(*) AS total_items_sold,

        COUNT(DISTINCT order_id) AS total_orders,

        SUM(price) AS product_value,

        SUM(freight_value) AS freight_value,

        SUM(item_total_value) AS total_item_value

    FROM {{ ref('fact_order_items') }}

    GROUP BY seller_id

),

seller_delivery AS (

    SELECT
        seller_id,

        AVG(
            DATE_DIFF(
                'day',
                order_purchase_timestamp,
                order_delivered_customer_date
            )
        ) AS average_delivery_days,

        COUNT(*) AS delivered_items,

        COUNT_IF(
            order_delivered_customer_date
            <= order_estimated_delivery_date
        ) AS on_time_delivered_items

    FROM {{ ref('fact_order_items') }}

    WHERE order_delivered_customer_date IS NOT NULL
      AND order_estimated_delivery_date IS NOT NULL

    GROUP BY seller_id

)

SELECT
    s.seller_id,
    s.seller_city,
    s.seller_state,

    COALESCE(ss.total_items_sold, 0) AS total_items_sold,
    COALESCE(ss.total_orders, 0) AS total_orders,

    ROUND(COALESCE(ss.product_value, 0), 2) AS product_value,
    ROUND(COALESCE(ss.freight_value, 0), 2) AS freight_value,
    ROUND(COALESCE(ss.total_item_value, 0), 2) AS total_item_value,

    ROUND(sd.average_delivery_days, 2) AS average_delivery_days,

    COALESCE(sd.delivered_items, 0) AS delivered_items,

    COALESCE(sd.on_time_delivered_items, 0) AS on_time_delivered_items,

    ROUND(
        100.0 * sd.on_time_delivered_items
        / NULLIF(sd.delivered_items, 0),
        2
    ) AS on_time_delivery_percentage

FROM {{ ref('dim_sellers') }} s

LEFT JOIN seller_sales ss
    ON s.seller_id = ss.seller_id

LEFT JOIN seller_delivery sd
    ON s.seller_id = sd.seller_id