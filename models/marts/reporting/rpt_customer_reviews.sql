WITH review_summary AS (

    SELECT
        review_score,

        COUNT(*) AS total_reviews,

        COUNT_IF(
            review_comment_message IS NOT NULL
            OR review_comment_title IS NOT NULL
        ) AS reviews_with_comments,

        COUNT_IF(
            review_comment_message IS NULL
            AND review_comment_title IS NULL
        ) AS reviews_without_comments

    FROM {{ ref('fact_reviews') }}

    GROUP BY review_score

),

review_totals AS (

    SELECT
        SUM(total_reviews) AS overall_reviews
    FROM review_summary

)

SELECT
    r.review_score,

    r.total_reviews,

    ROUND(
        100.0 * r.total_reviews / t.overall_reviews,
        2
    ) AS review_percentage,

    r.reviews_with_comments,
    r.reviews_without_comments,

    ROUND(
        100.0 * r.reviews_with_comments / r.total_reviews,
        2
    ) AS comment_percentage

FROM review_summary r

CROSS JOIN review_totals t