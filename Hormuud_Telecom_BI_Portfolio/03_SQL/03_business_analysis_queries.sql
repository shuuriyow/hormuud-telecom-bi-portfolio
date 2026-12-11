-- ============================================================================
-- HORMUUD TELECOM DATA ANALYTICS & BI PORTFOLIO PROJECT
-- File: 03_business_analysis_queries.sql
-- Purpose: Executive & operational SQL queries supporting telecom decisions
-- ============================================================================

USE HormuudTelecomBI;

-- 1. Executive KPI Summary (Completed Transactions)
SELECT
    COUNT(transaction_id) AS completed_transactions,
    COUNT(DISTINCT customer_id) AS active_buying_customers,
    ROUND(SUM(total_amount_usd), 2) AS total_revenue_usd,
    ROUND(AVG(total_amount_usd), 2) AS avg_transaction_value_usd
FROM FactTransaction
WHERE transaction_status = 'Completed';

-- 2. Monthly Revenue & Transaction Growth Trend (2024-2026)
SELECT
    d.year,
    d.month_number,
    d.year_month,
    COUNT(t.transaction_id) AS total_transactions,
    COUNT(DISTINCT t.customer_id) AS unique_buyers,
    ROUND(SUM(t.total_amount_usd), 2) AS monthly_revenue_usd
FROM FactTransaction t
JOIN DimDate d ON t.date_key = d.date_key
WHERE t.transaction_status = 'Completed'
GROUP BY d.year, d.month_number, d.year_month
ORDER BY d.year, d.month_number;

-- 3. Bundle Performance Ranking (Revenue, Volume, and Share %)
SELECT
    b.bundle_id,
    b.bundle_name,
    b.bundle_category,
    b.price_usd,
    COUNT(t.transaction_id) AS units_sold,
    ROUND(SUM(t.total_amount_usd), 2) AS total_revenue_usd,
    ROUND(100.0 * SUM(t.total_amount_usd) / SUM(SUM(t.total_amount_usd)) OVER (), 2) AS revenue_share_pct
FROM FactTransaction t
JOIN DimBundle b ON t.bundle_id = b.bundle_id
WHERE t.transaction_status = 'Completed'
GROUP BY b.bundle_id, b.bundle_name, b.bundle_category, b.price_usd
ORDER BY total_revenue_usd DESC;

-- 4. Regional Business Performance & ARPU (Average Revenue Per User)
SELECT
    c.region,
    c.city,
    COUNT(DISTINCT c.customer_id) AS registered_customers,
    COUNT(DISTINCT t.customer_id) AS transacting_customers,
    ROUND(COALESCE(SUM(t.total_amount_usd), 0), 2) AS total_revenue_usd,
    ROUND(COALESCE(SUM(t.total_amount_usd), 0) / COUNT(DISTINCT c.customer_id), 2) AS arpu_usd
FROM DimCustomer c
LEFT JOIN FactTransaction t
    ON c.customer_id = t.customer_id AND t.transaction_status = 'Completed'
GROUP BY c.region, c.city
ORDER BY total_revenue_usd DESC;

-- 5. Customer Segmentation & Purchasing Behavior
SELECT
    c.customer_segment,
    COUNT(DISTINCT c.customer_id) AS customer_count,
    COUNT(t.transaction_id) AS total_purchases,
    ROUND(COUNT(t.transaction_id) / COUNT(DISTINCT c.customer_id), 2) AS avg_purchases_per_customer,
    ROUND(SUM(t.total_amount_usd), 2) AS segment_revenue_usd,
    ROUND(AVG(t.total_amount_usd), 2) AS avg_basket_size_usd
FROM DimCustomer c
LEFT JOIN FactTransaction t
    ON c.customer_id = t.customer_id AND t.transaction_status = 'Completed'
GROUP BY c.customer_segment
ORDER BY segment_revenue_usd DESC;

-- 6. Payment Channel Adoption Analysis (EVC Plus vs USSD vs App)
SELECT
    payment_channel,
    COUNT(*) AS tx_count,
    ROUND(100.0 * COUNT(*) / SUM(COUNT(*)) OVER (), 2) AS tx_share_pct,
    ROUND(SUM(CASE WHEN transaction_status = 'Completed' THEN total_amount_usd ELSE 0 END), 2) AS completed_revenue_usd,
    ROUND(100.0 * SUM(CASE WHEN transaction_status = 'Failed' THEN 1 ELSE 0 END) / COUNT(*), 2) AS failure_rate_pct
FROM FactTransaction
GROUP BY payment_channel
ORDER BY completed_revenue_usd DESC;

-- 7. Customer Experience: Complaints by Type, Severity, and Resolution Time
SELECT
    complaint_type,
    severity,
    COUNT(*) AS total_complaints,
    SUM(CASE WHEN complaint_status IN ('Open', 'In Progress') THEN 1 ELSE 0 END) AS unresolved_complaints,
    ROUND(AVG(resolution_hours), 1) AS avg_resolution_hours,
    ROUND(AVG(satisfaction_score), 2) AS avg_csat_out_of_5
FROM FactComplaint
GROUP BY complaint_type, severity
ORDER BY total_complaints DESC;

-- 8. Network Reliability: Downtime & Root Cause Analysis by Technology and Region
SELECT
    region,
    technology,
    COUNT(incident_id) AS incident_count,
    ROUND(SUM(downtime_hours), 2) AS total_downtime_hours,
    ROUND(AVG(downtime_hours), 2) AS avg_mttr_hours,
    SUM(affected_customers_est) AS total_estimated_impacted_users
FROM FactNetworkIncident
GROUP BY region, technology
ORDER BY total_downtime_hours DESC;
