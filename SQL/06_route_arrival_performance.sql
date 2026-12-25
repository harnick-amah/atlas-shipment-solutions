SELECT
    origin.port_name || ' → ' || destination.port_name AS route,

    SUM(CASE
        WHEN s.scheduled_departure >= '2025-12-01'
         AND s.scheduled_departure < '2026-05-01'
        THEN 1 ELSE 0
    END) AS baseline_shipments,

    SUM(CASE
        WHEN s.scheduled_departure >= '2025-12-01'
         AND s.scheduled_departure < '2026-05-01'
         AND julianday(s.actual_arrival) -
             julianday(s.scheduled_arrival) >= 3
        THEN 1 ELSE 0
    END) AS baseline_late,

    ROUND(
        100.0 * SUM(CASE
            WHEN s.scheduled_departure >= '2025-12-01'
             AND s.scheduled_departure < '2026-05-01'
             AND julianday(s.actual_arrival) -
                 julianday(s.scheduled_arrival) >= 3
            THEN 1 ELSE 0
        END) /
        NULLIF(SUM(CASE
            WHEN s.scheduled_departure >= '2025-12-01'
             AND s.scheduled_departure < '2026-05-01'
            THEN 1 ELSE 0
        END), 0), 2
    ) AS baseline_late_rate,

    SUM(CASE
        WHEN s.scheduled_departure >= '2026-05-01'
         AND s.scheduled_departure < '2026-10-01'
        THEN 1 ELSE 0
    END) AS comparison_shipments,

    SUM(CASE
        WHEN s.scheduled_departure >= '2026-05-01'
         AND s.scheduled_departure < '2026-10-01'
         AND julianday(s.actual_arrival) -
             julianday(s.scheduled_arrival) >= 3
        THEN 1 ELSE 0
    END) AS comparison_late,

    ROUND(
        100.0 * SUM(CASE
            WHEN s.scheduled_departure >= '2026-05-01'
             AND s.scheduled_departure < '2026-10-01'
             AND julianday(s.actual_arrival) -
                 julianday(s.scheduled_arrival) >= 3
            THEN 1 ELSE 0
        END) /
        NULLIF(SUM(CASE
            WHEN s.scheduled_departure >= '2026-05-01'
             AND s.scheduled_departure < '2026-10-01'
            THEN 1 ELSE 0
        END), 0), 2
    ) AS comparison_late_rate

FROM shipments_baseline s

JOIN ports origin
    ON s.origin_port_id = origin.port_id

JOIN ports destination
    ON s.destination_port_id = destination.port_id

WHERE s.scheduled_departure >= '2025-12-01'
  AND s.scheduled_departure < '2026-10-01'

GROUP BY origin.port_name, destination.port_name

ORDER BY comparison_late_rate DESC;