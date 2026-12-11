# Hormuud Telecom Data Analytics & Business Intelligence Portfolio Project

> **Important Disclosure:** All datasets included in this project (`01_Data/*.csv`) are **fictional, synthetically generated datasets** modeled on the Somali telecommunications sector (using USD pricing, EVC Plus / USSD `*141#` payment channels, and Somali regional hubs). They do **not** represent confidential or actual operational records of Hormuud Telecom Somalia.

---

## Project Folder Structure
```text
Hormuud_Telecom_BI_Portfolio/
├── 01_Data/
│   ├── DimDate.csv                 (1,096 rows: 2024–2026 calendar)
│   ├── DimBundle.csv               (8 rows: Prepaid/Postpaid/Enterprise bundles)
│   ├── DimCustomer.csv             (5,000 rows: Subscribers across 8 Somali regions)
│   ├── FactTransaction.csv         (30,000 rows: Bundle purchase transactions)
│   ├── FactComplaint.csv           (1,400 rows: Customer support & CSAT tickets)
│   └── FactNetworkIncident.csv     (260 rows: Tower/fiber downtime logs)
├── 02_Excel/
│   └── Hormuud_Telecom_Data_Inventory.xlsx  (Data inventory, KPI benchmarks & chart)
├── 03_SQL/
│   ├── 01_create_database_and_tables.sql    (MySQL 8.0 DDL schema, PKs, FKs, indexes)
│   ├── 02_data_validation_queries.sql       (Post-import QA & integrity checks)
│   └── 03_business_analysis_queries.sql     (8 executive & operational SQL queries)
├── 04_PowerBI/
│   ├── Hormuud_Telecom_DAX_Measures.dax     (23 ready-to-use DAX KPIs)
│   └── PowerBI_Dashboard_Implementation_Guide.md
└── 05_Reports/
    ├── Data_Dictionary.md
    └── README.md
```

---

## Step-by-Step Execution Workflow

### Step 1: Create the MySQL 8.0 Database & Tables
1. Open **MySQL Workbench 8.0** and connect to your local instance (`MYSQL80`).
2. Go to **File** > **Open SQL Script...** and select `03_SQL/01_create_database_and_tables.sql`.
3. Click the **Lightning Bolt (Execute)** icon to create `HormuudTelecomBI` and all six tables.
4. Refresh the **Schemas** sidebar on the left to confirm `hormuudtelecombi` appears.

### Step 2: Import CSVs Using MySQL Workbench Table Data Import Wizard
> **Critical Import Order:** Because foreign keys enforce referential integrity, always import the **3 Dimension tables first**, followed by the **3 Fact tables**:
> 1. `DimDate.csv` -> `hormuudtelecombi.dimdate`
> 2. `DimBundle.csv` -> `hormuudtelecombi.dimbundle`
> 3. `DimCustomer.csv` -> `hormuudtelecombi.dimcustomer`
> 4. `FactTransaction.csv` -> `hormuudtelecombi.facttransaction`
> 5. `FactComplaint.csv` -> `hormuudtelecombi.factcomplaint`
> 6. `FactNetworkIncident.csv` -> `hormuudtelecombi.factnetworkincident`

**How to run the Wizard for each table:**
1. In the **Schemas** panel, expand `hormuudtelecombi` > **Tables**.
2. Right-click the target table (e.g., `dimdate`) and select **Table Data Import Wizard**.
3. Browse to the matching CSV file in `01_Data/` and click **Next**.
4. Select **Use existing table** (`hormuudtelecombi.dimdate`) and click **Next**.
5. Verify that all CSV columns map 1-to-1 to the table columns (for `FactComplaint.csv`, empty strings automatically map to `NULL` for `resolution_hours` and `satisfaction_score`), then click **Next** > **Next** > **Finish**.

### Step 3: Validate Data & Run Analytical SQL Queries
1. Open and execute `03_SQL/02_data_validation_queries.sql` to verify exact row counts (`1,096`, `8`, `5,000`, `30,000`, `1,400`, `260`) and zero orphan foreign keys.
2. Compare your results against `02_Excel/Hormuud_Telecom_Data_Inventory.xlsx` (`Executive_Summary_Stats` tab).
3. Open and execute `03_SQL/03_business_analysis_queries.sql` to generate insights on monthly revenue growth, ARPU by region, EVC Plus channel adoption, complaint MTTR, and tower downtime root causes.

### Step 4: Build the 4-Page Power BI Dashboard
Follow `04_PowerBI/PowerBI_Dashboard_Implementation_Guide.md` and copy the measures from `04_PowerBI/Hormuud_Telecom_DAX_Measures.dax` to build:
- **Page 1:** Executive Overview
- **Page 2:** Customer Analytics
- **Page 3:** Customer Experience
- **Page 4:** Network Performance
