-- ============================================================================
-- HORMUUD TELECOM DATA ANALYTICS & BI PORTFOLIO PROJECT
-- File: 01_create_database_and_tables.sql
-- Target RDBMS: MySQL 8.0 (Local Instance: MYSQL80)
-- Disclaimer: Simulated synthetic dataset modeled on the Somali telecom market.
--             Not official Hormuud Telecom proprietary company data.
-- ============================================================================

DROP DATABASE IF EXISTS HormuudTelecomBI;
CREATE DATABASE HormuudTelecomBI
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

USE HormuudTelecomBI;

-- Enable local_infile if needed for CLI imports (optional for Workbench Wizard)
SET GLOBAL local_infile = 1;

-- ----------------------------------------------------------------------------
-- 1. Dimension Table: DimDate (2024 - 2026)
-- ----------------------------------------------------------------------------
CREATE TABLE DimDate (
    date_key INT NOT NULL,
    full_date DATE NOT NULL,
    year SMALLINT NOT NULL,
    quarter VARCHAR(4) NOT NULL,
    month_number TINYINT NOT NULL,
    month_name VARCHAR(15) NOT NULL,
    year_month VARCHAR(7) NOT NULL,
    week_of_year TINYINT NOT NULL,
    day_of_month TINYINT NOT NULL,
    day_name VARCHAR(15) NOT NULL,
    is_weekend TINYINT(1) NOT NULL DEFAULT 0,
    PRIMARY KEY (date_key),
    UNIQUE KEY uk_dimdate_fulldate (full_date),
    INDEX idx_dimdate_year_month (year, month_number)
) ENGINE=InnoDB;

-- ----------------------------------------------------------------------------
-- 2. Dimension Table: DimBundle
-- ----------------------------------------------------------------------------
CREATE TABLE DimBundle (
    bundle_id INT NOT NULL,
    bundle_name VARCHAR(100) NOT NULL,
    bundle_category VARCHAR(50) NOT NULL,
    data_volume_mb INT NOT NULL,
    voice_minutes INT NOT NULL DEFAULT 0,
    sms_count INT NOT NULL DEFAULT 0,
    validity_days INT NOT NULL,
    price_usd DECIMAL(10, 2) NOT NULL,
    plan_type VARCHAR(30) NOT NULL,
    PRIMARY KEY (bundle_id),
    INDEX idx_dimbundle_category (bundle_category)
) ENGINE=InnoDB;

-- ----------------------------------------------------------------------------
-- 3. Dimension Table: DimCustomer
-- ----------------------------------------------------------------------------
CREATE TABLE DimCustomer (
    customer_id INT NOT NULL,
    msisdn VARCHAR(20) NOT NULL,
    full_name VARCHAR(120) NOT NULL,
    gender VARCHAR(10) NOT NULL,
    age TINYINT UNSIGNED NOT NULL,
    region VARCHAR(60) NOT NULL,
    city VARCHAR(60) NOT NULL,
    customer_segment VARCHAR(50) NOT NULL,
    sim_technology VARCHAR(30) NOT NULL,
    registration_date DATE NOT NULL,
    account_status VARCHAR(20) NOT NULL,
    PRIMARY KEY (customer_id),
    UNIQUE KEY uk_dimcustomer_msisdn (msisdn),
    INDEX idx_dimcustomer_region (region),
    INDEX idx_dimcustomer_segment (customer_segment),
    INDEX idx_dimcustomer_status (account_status)
) ENGINE=InnoDB;

-- ----------------------------------------------------------------------------
-- 4. Fact Table: FactTransaction
-- ----------------------------------------------------------------------------
CREATE TABLE FactTransaction (
    transaction_id INT NOT NULL,
    date_key INT NOT NULL,
    transaction_timestamp DATETIME NOT NULL,
    customer_id INT NOT NULL,
    bundle_id INT NOT NULL,
    payment_channel VARCHAR(50) NOT NULL,
    quantity INT NOT NULL DEFAULT 1,
    discount_pct DECIMAL(5, 2) NOT NULL DEFAULT 0.00,
    total_amount_usd DECIMAL(10, 2) NOT NULL,
    transaction_status VARCHAR(20) NOT NULL,
    PRIMARY KEY (transaction_id),
    INDEX idx_facttx_date (date_key),
    INDEX idx_facttx_customer (customer_id),
    INDEX idx_facttx_bundle (bundle_id),
    INDEX idx_facttx_status (transaction_status),
    CONSTRAINT fk_facttx_date FOREIGN KEY (date_key) REFERENCES DimDate(date_key),
    CONSTRAINT fk_facttx_customer FOREIGN KEY (customer_id) REFERENCES DimCustomer(customer_id),
    CONSTRAINT fk_facttx_bundle FOREIGN KEY (bundle_id) REFERENCES DimBundle(bundle_id)
) ENGINE=InnoDB;

-- ----------------------------------------------------------------------------
-- 5. Fact Table: FactComplaint
-- ----------------------------------------------------------------------------
CREATE TABLE FactComplaint (
    complaint_id INT NOT NULL,
    date_key INT NOT NULL,
    customer_id INT NOT NULL,
    complaint_type VARCHAR(80) NOT NULL,
    severity VARCHAR(20) NOT NULL,
    support_channel VARCHAR(50) NOT NULL,
    complaint_status VARCHAR(25) NOT NULL,
    resolution_hours DECIMAL(6, 1) NULL,
    satisfaction_score TINYINT NULL,
    PRIMARY KEY (complaint_id),
    INDEX idx_factcomp_date (date_key),
    INDEX idx_factcomp_customer (customer_id),
    INDEX idx_factcomp_type_sev (complaint_type, severity),
    INDEX idx_factcomp_status (complaint_status),
    CONSTRAINT fk_factcomp_date FOREIGN KEY (date_key) REFERENCES DimDate(date_key),
    CONSTRAINT fk_factcomp_customer FOREIGN KEY (customer_id) REFERENCES DimCustomer(customer_id)
) ENGINE=InnoDB;

-- ----------------------------------------------------------------------------
-- 6. Fact Table: FactNetworkIncident
-- ----------------------------------------------------------------------------
CREATE TABLE FactNetworkIncident (
    incident_id INT NOT NULL,
    date_key INT NOT NULL,
    region VARCHAR(60) NOT NULL,
    city VARCHAR(60) NOT NULL,
    site_code VARCHAR(30) NOT NULL,
    technology VARCHAR(30) NOT NULL,
    root_cause VARCHAR(100) NOT NULL,
    incident_severity VARCHAR(20) NOT NULL,
    downtime_hours DECIMAL(6, 2) NOT NULL,
    affected_customers_est INT NOT NULL,
    incident_status VARCHAR(25) NOT NULL,
    PRIMARY KEY (incident_id),
    INDEX idx_factnet_date (date_key),
    INDEX idx_factnet_region (region),
    INDEX idx_factnet_tech (technology),
    CONSTRAINT fk_factnet_date FOREIGN KEY (date_key) REFERENCES DimDate(date_key)
) ENGINE=InnoDB;

-- Verify tables created
SHOW TABLES;
