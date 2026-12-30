WITH date_bounds AS (
    SELECT
        CAST(MIN(order_purchase_timestamp) AS DATE) AS min_date,
        CAST(MAX(order_purchase_timestamp) AS DATE) AS max_date
    FROM {{ ref('stg_orders') }}
),

date_spine AS (
    SELECT calendar_date
    FROM date_bounds
    CROSS JOIN UNNEST(
        SEQUENCE(min_date, max_date, INTERVAL '1' DAY)
    ) AS dates(calendar_date)
)

SELECT
    CAST(DATE_FORMAT(calendar_date, '%Y%m%d') AS INTEGER) AS date_key,

    CAST(DATE_FORMAT(calendar_date, '%Y-%m-%d') AS VARCHAR) AS full_date,

    YEAR(calendar_date) AS year,
    QUARTER(calendar_date) AS quarter,
    MONTH(calendar_date) AS month_number,
    DATE_FORMAT(calendar_date, '%M') AS month_name,

    WEEK_OF_YEAR(calendar_date) AS week_number,
    DAY_OF_MONTH(calendar_date) AS day_of_month,
    DAY_OF_WEEK(calendar_date) AS day_of_week,
    DATE_FORMAT(calendar_date, '%W') AS day_name,

    CASE
        WHEN DAY_OF_WEEK(calendar_date) IN (6, 7) THEN TRUE
        ELSE FALSE
    END AS is_weekend

FROM date_spine