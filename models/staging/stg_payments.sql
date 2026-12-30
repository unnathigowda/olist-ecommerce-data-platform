SELECT
    regexp_replace(trim(BOTH FROM order_id), '^"|"$', '') AS order_id,
    payment_sequential,
    LOWER(TRIM(BOTH FROM payment_type)) AS payment_type,
    payment_installments,
    payment_value
FROM {{ source('olist_raw', 'raw_payments') }}