SELECT
    order_id,
    order_item_id,
    product_id,
    seller_id,

    customer_id,

    order_status,
    order_purchase_timestamp,
    order_approved_at,
    order_delivered_carrier_date,
    order_delivered_customer_date,
    order_estimated_delivery_date,

    product_category_name,
    product_category_name_english,

    seller_city,
    seller_state,

    shipping_limit_date,

    price,
    freight_value,
    item_total_value

FROM {{ ref('int_order_items_enriched') }}