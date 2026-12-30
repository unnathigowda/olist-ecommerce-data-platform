SELECT
    TRIM(BOTH '"' FROM TRIM(BOTH FROM order_id)) AS order_id,
    order_item_id,
    TRIM(BOTH '"' FROM TRIM(BOTH FROM product_id)) AS product_id,
    TRIM(BOTH '"' FROM TRIM(BOTH FROM seller_id)) AS seller_id,
    shipping_limit_date,
    price,
    freight_value
FROM {{ source('olist_raw', 'raw_order_items') }}