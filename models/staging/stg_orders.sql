SELECT
    regexp_replace(trim(BOTH FROM col0), '^"|"$', '') AS order_id,
    regexp_replace(trim(BOTH FROM col1), '^"|"$', '') AS customer_id,
    regexp_replace(trim(BOTH FROM col2), '^"|"$', '') AS order_status,
    TRY_CAST(regexp_replace(trim(BOTH FROM col3), '^"|"$', '') AS timestamp) AS order_purchase_timestamp,
    TRY_CAST(regexp_replace(trim(BOTH FROM col4), '^"|"$', '') AS timestamp) AS order_approved_at,
    TRY_CAST(regexp_replace(trim(BOTH FROM col5), '^"|"$', '') AS timestamp) AS order_delivered_carrier_date,
    TRY_CAST(regexp_replace(trim(BOTH FROM col6), '^"|"$', '') AS timestamp) AS order_delivered_customer_date,
    TRY_CAST(regexp_replace(trim(BOTH FROM col7), '^"|"$', '') AS timestamp) AS order_estimated_delivery_date
FROM {{ source('olist_raw', 'raw_orders') }}
WHERE LOWER(regexp_replace(trim(BOTH FROM col0), '^"|"$', '')) <> 'order_id'