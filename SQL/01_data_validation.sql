
-- =====================================================
-- ATLAS SHIPMENT SOLUTIONS
-- 01 - DATA VALIDATION
-- =====================================================
-- Purpose:
-- Validate shipment records for duplicate references,
-- missing values, invalid relationships and date issues.
--
-- Dataset: shipments_baseline (1,000 records)
-- =====================================================


-- 1. CHECK FOR DUPLICATE SHIPMENT REFERENCES

SELECT
    shipment_reference,
    COUNT(*) AS record_count

FROM shipments_baseline

GROUP BY shipment_reference

HAVING COUNT(*) > 1;


-- 2. CHECK FOR MISSING VALUES IN KEY FIELDS

SELECT
    COUNT(*) AS total_records,

    SUM(CASE WHEN shipment_reference IS NULL
        THEN 1 ELSE 0 END) AS missing_references,

    SUM(CASE WHEN customer_id IS NULL
        THEN 1 ELSE 0 END) AS missing_customers,

    SUM(CASE WHEN vessel_id IS NULL
        THEN 1 ELSE 0 END) AS missing_vessels,

    SUM(CASE WHEN origin_port_id IS NULL
        THEN 1 ELSE 0 END) AS missing_origin_ports,

    SUM(CASE WHEN destination_port_id IS NULL
        THEN 1 ELSE 0 END) AS missing_destination_ports,

    SUM(CASE WHEN scheduled_departure IS NULL
        THEN 1 ELSE 0 END) AS missing_departure_dates,

    SUM(CASE WHEN scheduled_arrival IS NULL
        THEN 1 ELSE 0 END) AS missing_scheduled_arrivals,

    SUM(CASE WHEN actual_arrival IS NULL
        THEN 1 ELSE 0 END) AS missing_actual_arrivals

FROM shipments_baseline;


-- 3. CHECK REFERENTIAL INTEGRITY

SELECT
    COUNT(*) AS total_shipments,

    SUM(CASE WHEN c.customer_id IS NULL
        THEN 1 ELSE 0 END) AS invalid_customers,

    SUM(CASE WHEN v.vessel_id IS NULL
        THEN 1 ELSE 0 END) AS invalid_vessels,

    SUM(CASE WHEN origin.port_id IS NULL
        THEN 1 ELSE 0 END) AS invalid_origin_ports,

    SUM(CASE WHEN destination.port_id IS NULL
        THEN 1 ELSE 0 END) AS invalid_destination_ports

FROM shipments_baseline s

LEFT JOIN customers c
    ON s.customer_id = c.customer_id

LEFT JOIN vessels v
    ON s.vessel_id = v.vessel_id

LEFT JOIN ports origin
    ON s.origin_port_id = origin.port_id

LEFT JOIN ports destination
    ON s.destination_port_id = destination.port_id;


-- 4. CHECK DATE CONSISTENCY

SELECT
    COUNT(*) AS total_shipments,

    SUM(CASE
        WHEN scheduled_arrival < scheduled_departure
        THEN 1 ELSE 0
    END) AS invalid_scheduled_dates,

    SUM(CASE
        WHEN actual_arrival < scheduled_departure
        THEN 1 ELSE 0
    END) AS invalid_actual_dates,

    SUM(CASE
        WHEN actual_arrival IS NULL
        THEN 1 ELSE 0
    END) AS missing_actual_arrivals

FROM shipments_baseline;
