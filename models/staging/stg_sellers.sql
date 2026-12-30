SELECT
    TRIM(BOTH FROM seller_id) AS seller_id,
    TRIM(BOTH FROM seller_zip_code_prefix) AS seller_zip_code_prefix,
    LOWER(TRIM(BOTH FROM seller_city)) AS seller_city,
    UPPER(TRIM(BOTH FROM seller_state)) AS seller_state
FROM {{ source('olist_raw', 'raw_sellers_fixed') }}