-- =====================================================
-- ATLAS SHIPMENT SOLUTIONS
-- 02 - DATA PREPARATION AND VERIFICATION
-- =====================================================
--
-- Purpose:
-- Document and verify the prepared baseline datasets.
--
-- Tables:
-- shipments
-- shipments_baseline
-- vessel_calls
-- vessel_calls_baseline
--
-- Checks:
-- 1. Record counts
-- 2. Original-to-baseline ID coverage
-- 3. Baseline-to-original ID coverage
--
-- Note:
-- These queries verify existing baseline snapshots.
-- They do not recreate or modify the tables.
-- =====================================================
-- 1. BASELINE DATASET RECORD COUNTS

SELECT
    'shipments' AS dataset,
    (SELECT COUNT(*) FROM shipments) AS original_records,
    (SELECT COUNT(*) FROM shipments_baseline) AS baseline_records

UNION ALL

SELECT
    'vessel_calls',
    (SELECT COUNT(*) FROM vessel_calls),
    (SELECT COUNT(*) FROM vessel_calls_baseline);
	
	-- 2. ORIGINAL-TO-BASELINE ID COVERAGE

-- Check shipment IDs
SELECT COUNT(*) AS unmatched_shipments
FROM shipments s
WHERE NOT EXISTS (
    SELECT 1
    FROM shipments_baseline b
    WHERE b.shipment_id = s.shipment_id
);

-- Check vessel call IDs
SELECT COUNT(*) AS unmatched_vessel_calls
FROM vessel_calls v
WHERE NOT EXghISTS (
    SELECT 1
    FROM vessel_calls_baseline b
    WHERE b.vessel_call_id = v.vessel_call_id
);

-- 3. BASELINE-TO-ORIGINAL ID COVERAGE

-- Check shipment IDs
SELECT COUNT(*) AS baseline_shipments_not_in_original
FROM shipments_baseline b
WHERE NOT EXISTS (
    SELECT 1
    FROM shipments s
    WHERE s.shipment_id = b.shipment_id
);

-- Check vessel call IDs
SELECT COUNT(*) AS baseline_vessel_calls_not_in_original
FROM vessel_calls_baseline b
WHERE NOT EXISTS (
    SELECT 1
    FROM vessel_calls v
    WHERE v.vessel_call_id = b.vessel_call_id
);

-- 4. BASELINE DATASET DATE RANGES

SELECT
    'shipments' AS dataset,
    MIN(scheduled_departure) AS earliest_departure,
    MAX(scheduled_departure) AS latest_departure,
    COUNT(*) AS total_records
FROM shipments_baseline

UNION ALL

SELECT
    'vessel_calls',
    MIN(scheduled_arrival),
    MAX(scheduled_arrival),
    COUNT(*)
FROM vessel_calls_baseline;