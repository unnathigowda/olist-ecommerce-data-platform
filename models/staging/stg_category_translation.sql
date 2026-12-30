SELECT
    NULLIF(TRIM(BOTH FROM col0), '') AS product_category_name,
    NULLIF(TRIM(BOTH FROM col1), '') AS product_category_name_english
FROM {{ source('olist_raw', 'raw_category_translation') }}
WHERE (
    LOWER(TRIM(BOTH FROM col0)) <> 'product_category_name'
    AND LOWER(TRIM(BOTH FROM col1)) <> 'product_category_name_english'
)