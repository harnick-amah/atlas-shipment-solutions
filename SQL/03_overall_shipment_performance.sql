
SELECT
    'Baseline' AS reporting_period,

    COUNT(*) AS total_shipments,

    SUM(CASE
        WHEN julianday(actual_arrival) -
             julianday(scheduled_arrival) >= 3
        THEN 1 ELSE 0
    END) AS late_shipments,

    ROUND(
        100.0 * SUM(CASE
            WHEN julianday(actual_arrival) -
                 julianday(scheduled_arrival) >= 3
            THEN 1 ELSE 0
        END) / COUNT(*),
        2
    ) AS late_shipment_rate

FROM shipments_baseline

WHERE scheduled_departure >= '2025-12-01'
  AND scheduled_departure < '2026-05-01'

UNION ALL

SELECT
    'Comparison' AS reporting_period,

    COUNT(*) AS total_shipments,

    SUM(CASE
        WHEN julianday(actual_arrival) -
             julianday(scheduled_arrival) >= 3
        THEN 1 ELSE 0
    END) AS late_shipments,

    ROUND(
        100.0 * SUM(CASE
            WHEN julianday(actual_arrival) -
                 julianday(scheduled_arrival) >= 3
            THEN 1 ELSE 0
        END) / COUNT(*),
        2
    ) AS late_shipment_rate

FROM shipments_baseline

WHERE scheduled_departure >= '2026-05-01'
  AND scheduled_departure < '2026-10-01';
