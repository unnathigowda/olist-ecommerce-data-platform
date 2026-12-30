SELECT
    p.product_id,
    p.product_category_name,
    c.product_category_name_english,

    COALESCE(
        c.product_category_name_english,
        p.product_category_name,
        'Uncategorized'
    ) AS product_category_display,

    CASE
        WHEN p.product_category_name IS NULL
            THEN 'Missing Category'
        WHEN c.product_category_name IS NULL
            THEN 'Translation Missing'
        ELSE 'Translated'
    END AS category_translation_status,

    p.product_name_length,
    p.product_description_length,
    p.product_photos_qty,
    p.product_weight_g,
    p.product_length_cm,
    p.product_height_cm,
    p.product_width_cm

FROM {{ ref('stg_products') }} p

LEFT JOIN {{ ref('stg_category_translation') }} c
    ON p.product_category_name = c.product_category_name