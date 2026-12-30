WITH payment_summary AS (

    SELECT
        payment_type,

        COUNT(*) AS total_transactions,

        COUNT(DISTINCT order_id) AS total_orders,

        SUM(payment_value) AS total_payment_value,

        AVG(payment_value) AS average_payment_value,

        AVG(
            CASE
                WHEN payment_installments > 0
                THEN payment_installments
            END
        ) AS average_installments

    FROM {{ ref('fact_payments') }}

    GROUP BY payment_type

),

payment_totals AS (

    SELECT
        SUM(total_payment_value) AS overall_payment_value
    FROM payment_summary

)

SELECT
    p.payment_type,

    p.total_transactions,
    p.total_orders,

    ROUND(p.total_payment_value, 2) AS total_payment_value,

    ROUND(p.average_payment_value, 2) AS average_payment_value,

    ROUND(p.average_installments, 2) AS average_installments,

    ROUND(
        100.0 * p.total_payment_value
        / NULLIF(t.overall_payment_value, 0),
        2
    ) AS payment_value_percentage

FROM payment_summary p

CROSS JOIN payment_totals t