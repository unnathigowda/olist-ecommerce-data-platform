SELECT
    TRIM(BOTH FROM customer_id) AS customer_id,
    TRIM(BOTH FROM customer_unique_id) AS customer_unique_id,
    TRIM(BOTH FROM customer_zip_code_prefix) AS customer_zip_code_prefix,
    LOWER(TRIM(BOTH FROM customer_city)) AS customer_city,
    UPPER(TRIM(BOTH FROM customer_state)) AS customer_state
FROM {{ source('olist_raw', 'raw_customers_fixed') }}