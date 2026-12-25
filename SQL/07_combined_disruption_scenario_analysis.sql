
WITH scenario_affected AS (

    SELECT
        shipment_id,
        additional_delay_days
    FROM singapore_congestion_scenario

    UNION ALL

    SELECT
        shipment_id,
        additional_delay_days
    FROM atlantic_bridge_scenario

),

affected_shipments AS (

    SELECT
        shipment_id,
        MAX(additional_delay_days) AS additional_delay_days
    FROM scenario_affected
    GROUP BY shipment_id

),

comparison_shipments AS (

    SELECT
        s.shipment_id,

        julianday(s.actual_arrival) -
        julianday(s.scheduled_arrival) AS original_delay_days,

        COALESCE(a.additional_delay_days, 0)
            AS additional_delay_days

    FROM shipments_baseline s

    LEFT JOIN affected_shipments a
        ON s.shipment_id = a.shipment_id

    WHERE s.scheduled_departure >= '2026-05-01'
      AND s.scheduled_departure < '2026-10-01'

)

SELECT

    COUNT(*) AS total_comparison_shipments,

    SUM(CASE
        WHEN original_delay_days >= 3
        THEN 1 ELSE 0
    END) AS original_late_shipments,

    ROUND(
        100.0 * SUM(CASE
            WHEN original_delay_days >= 3
            THEN 1 ELSE 0
        END) / COUNT(*), 2
    ) AS original_late_rate,

    SUM(CASE
        WHEN additional_delay_days > 0
        THEN 1 ELSE 0
    END) AS affected_shipments,

    SUM(CASE
        WHEN additional_delay_days > 0
         AND original_delay_days >= 3
        THEN 1 ELSE 0
    END) AS already_late,

    SUM(CASE
        WHEN additional_delay_days > 0
         AND original_delay_days < 3
         AND original_delay_days + additional_delay_days >= 3
        THEN 1 ELSE 0
    END) AS newly_late,

    SUM(CASE
        WHEN original_delay_days >= 3
          OR original_delay_days + additional_delay_days >= 3
        THEN 1 ELSE 0
    END) AS scenario_adjusted_late_shipments,

    ROUND(
        100.0 * SUM(CASE
            WHEN original_delay_days >= 3
              OR original_delay_days + additional_delay_days >= 3
            THEN 1 ELSE 0
        END) / COUNT(*), 2
    ) AS scenario_adjusted_late_rate

FROM comparison_shipments;
