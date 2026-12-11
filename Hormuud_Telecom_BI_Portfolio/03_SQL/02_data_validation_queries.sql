-- ============================================================================
-- HORMUUD TELECOM DATA ANALYTICS & BI PORTFOLIO PROJECT
-- File: 02_data_validation_queries.sql
-- Purpose: Post-import data quality, row count, referential integrity, and range checks
-- ============================================================================

USE HormuudTelecomBI;

-- 1. Row Count Verification (Expected: 1096, 8, 5000, 30000, 1400, 260)
SELECT 'DimDate' AS table_name, COUNT(*) AS row_count FROM DimDate
UNION ALL
SELECT 'DimBundle', COUNT(*) FROM DimBundle
UNION ALL
SELECT 'DimCustomer', COUNT(*) FROM DimCustomer
UNION ALL
SELECT 'FactTransaction', COUNT(*) FROM FactTransaction
UNION ALL
SELECT 'FactComplaint', COUNT(*) FROM FactComplaint
UNION ALL
SELECT 'FactNetworkIncident', COUNT(*) FROM FactNetworkIncident;

-- 2. Primary Key Uniqueness Checks (Should return 0 rows for all)
SELECT customer_id, COUNT(*) AS dup_count FROM DimCustomer GROUP BY customer_id HAVING COUNT(*) > 1;
SELECT transaction_id, COUNT(*) AS dup_count FROM FactTransaction GROUP BY transaction_id HAVING COUNT(*) > 1;
SELECT complaint_id, COUNT(*) AS dup_count FROM FactComplaint GROUP BY complaint_id HAVING COUNT(*) > 1;
SELECT incident_id, COUNT(*) AS dup_count FROM FactNetworkIncident GROUP BY incident_id HAVING COUNT(*) > 1;

-- 3. Orphan Foreign Key Checks (Should return 0 orphan records)
SELECT COUNT(*) AS orphan_tx_customers
FROM FactTransaction t
LEFT JOIN DimCustomer c ON t.customer_id = c.customer_id
WHERE c.customer_id IS NULL;

SELECT COUNT(*) AS orphan_tx_bundles
FROM FactTransaction t
LEFT JOIN DimBundle b ON t.bundle_id = b.bundle_id
WHERE b.bundle_id IS NULL;

SELECT COUNT(*) AS orphan_complaint_customers
FROM FactComplaint fc
LEFT JOIN DimCustomer c ON fc.customer_id = c.customer_id
WHERE c.customer_id IS NULL;

-- 4. Null & Negative Value Sanity Checks
SELECT
    SUM(CASE WHEN total_amount_usd < 0 THEN 1 ELSE 0 END) AS negative_amounts,
    SUM(CASE WHEN quantity <= 0 THEN 1 ELSE 0 END) AS invalid_quantities,
    MIN(transaction_timestamp) AS earliest_tx,
    MAX(transaction_timestamp) AS latest_tx
FROM FactTransaction;

-- 5. Complaint Resolution Consistency Check (Open/In Progress should have NULL resolution_hours)
SELECT
    complaint_status,
    COUNT(*) AS total_records,
    SUM(CASE WHEN resolution_hours IS NULL THEN 1 ELSE 0 END) AS null_resolution_count,
    ROUND(AVG(resolution_hours), 2) AS avg_resolution_hours
FROM FactComplaint
GROUP BY complaint_status;
