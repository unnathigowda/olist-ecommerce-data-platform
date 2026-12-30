SELECT
    TRIM(BOTH FROM review_id) AS review_id,
    TRIM(BOTH FROM order_id) AS order_id,
    CAST(review_score AS INTEGER) AS review_score,
    NULLIF(TRIM(BOTH FROM review_comment_title), '') AS review_comment_title,
    NULLIF(TRIM(BOTH FROM review_comment_message), '') AS review_comment_message,
    TRY_CAST(review_creation_date AS timestamp) AS review_creation_date,
    TRY_CAST(review_answer_timestamp AS timestamp) AS review_answer_timestamp
FROM {{ source('olist_raw', 'reviews_parquet') }}