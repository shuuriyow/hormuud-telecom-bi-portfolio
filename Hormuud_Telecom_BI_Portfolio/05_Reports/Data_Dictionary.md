# Data Dictionary — Hormuud Telecom BI Portfolio Project
> **Disclaimer:** All tables, subscriber MSISDNs, transactions, complaints, and network incidents in this repository are **100% synthetic simulated data** generated for educational and portfolio demonstration purposes. They do not represent actual proprietary data of Hormuud Telecom Somalia.

---

## 1. `DimDate` (1,096 Rows | 2024–2026)
| Column Name | MySQL Data Type | Key | Description |
| :--- | :--- | :--- | :--- |
| `date_key` | `INT` | PK | Smart integer date key (`YYYYMMDD`, e.g., `20260715`) |
| `full_date` | `DATE` | UK | Standard ISO calendar date (`YYYY-MM-DD`) |
| `year` | `SMALLINT` | | Calendar year (`2024`, `2025`, `2026`) |
| `quarter` | `VARCHAR(4)` | | Calendar quarter (`Q1`–`Q4`) |
| `month_number` | `TINYINT` | | Month index (`1`–`12`) |
| `month_name` | `VARCHAR(15)` | | Full English month name |
| `year_month` | `VARCHAR(7)` | | Year-month label (`YYYY-MM`) for time-series charts |
| `week_of_year` | `TINYINT` | | Week number (`1`–`53`) |
| `day_of_month` | `TINYINT` | | Day of month (`1`–`31`) |
| `day_name` | `VARCHAR(15)` | | Day of week (`Monday`–`Sunday`) |
| `is_weekend` | `TINYINT(1)` | | `1` for Thursday/Friday (Somali weekend), `0` for Sat–Wed |

---

## 2. `DimBundle` (8 Rows)
| Column Name | MySQL Data Type | Key | Description |
| :--- | :--- | :--- | :--- |
| `bundle_id` | `INT` | PK | Unique bundle identifier (`1`–`8`) |
| `bundle_name` | `VARCHAR(100)` | | Commercial package name (e.g., `Monthly Anfac 12GB`) |
| `bundle_category` | `VARCHAR(50)` | | `Data Only`, `Combo`, or `Enterprise Combo` |
| `data_volume_mb` | `INT` | | Included data allowance in Megabytes |
| `voice_minutes` | `INT` | | Included on-net/local voice minutes |
| `sms_count` | `INT` | | Included SMS allowance |
| `validity_days` | `INT` | | Bundle validity period (`1`, `7`, or `30` days) |
| `price_usd` | `DECIMAL(10,2)` | | Standard retail price in USD |
| `plan_type` | `VARCHAR(30)` | | `Prepaid`, `Postpaid`, or `Enterprise` |

---

## 3. `DimCustomer` (5,000 Rows)
| Column Name | MySQL Data Type | Key | Description |
| :--- | :--- | :--- | :--- |
| `customer_id` | `INT` | PK | Unique customer identifier (`1`–`5000`) |
| `msisdn` | `VARCHAR(20)` | UK | Simulated Somali mobile number (`+25261XXXXXXX`) |
| `full_name` | `VARCHAR(120)` | | Synthetic Somali subscriber name |
| `gender` | `VARCHAR(10)` | | `Male` or `Female` |
| `age` | `TINYINT UNSIGNED` | | Subscriber age (`18`–`72`) |
| `region` | `VARCHAR(60)` | | Somali administrative region (`Banadir`, `Woqooyi Galbeed`, `Bari`, `Lower Juba`, `Bay`, `Mudug`, `Gedo`, `Hiiraan`) |
| `city` | `VARCHAR(60)` | | Primary city (`Mogadishu`, `Hargeisa`, `Bosaso`, `Kismayo`, `Baidoa`, `Galkayo`, `Bardhere`, `Beledweyne`) |
| `customer_segment` | `VARCHAR(50)` | | `Individual Youth`, `Standard Consumer`, `High-Value Retail`, `SME Business`, `Corporate Enterprise` |
| `sim_technology` | `VARCHAR(30)` | | SIM capability (`4G LTE`, `5G Ready`, `3G Legacy`) |
| `registration_date` | `DATE` | | Account activation date (`2020-01-01` to `2026-09-30`) |
| `account_status` | `VARCHAR(20)` | | `Active`, `Inactive`, or `Suspended` |

---

## 4. `FactTransaction` (30,000 Rows)
| Column Name | MySQL Data Type | Key | Description |
| :--- | :--- | :--- | :--- |
| `transaction_id` | `INT` | PK | Unique transaction ID (`100001`–`130000`) |
| `date_key` | `INT` | FK | Links to `DimDate.date_key` |
| `transaction_timestamp` | `DATETIME` | | Exact purchase date and time |
| `customer_id` | `INT` | FK | Links to `DimCustomer.customer_id` |
| `bundle_id` | `INT` | FK | Links to `DimBundle.bundle_id` |
| `payment_channel` | `VARCHAR(50)` | | `EVC Plus Mobile Money`, `USSD *141#`, `MyHormuud App`, `Authorized Agent` |
| `quantity` | `INT` | | Number of bundle units purchased (`1`–`3`) |
| `discount_pct` | `DECIMAL(5,2)` | | Promotional discount (`0.00`, `0.05`, `0.10`) |
| `total_amount_usd` | `DECIMAL(10,2)` | | Net billed amount in USD |
| `transaction_status` | `VARCHAR(20)` | | `Completed`, `Failed`, or `Reversed` |

---

## 5. `FactComplaint` (1,400 Rows)
| Column Name | MySQL Data Type | Key | Description |
| :--- | :--- | :--- | :--- |
| `complaint_id` | `INT` | PK | Unique support ticket ID (`5001`–`6400`) |
| `date_key` | `INT` | FK | Links to `DimDate.date_key` |
| `customer_id` | `INT` | FK | Links to `DimCustomer.customer_id` |
| `complaint_type` | `VARCHAR(80)` | | Issue category (`Slow Data Speed`, `Network Drop / No Signal`, etc.) |
| `severity` | `VARCHAR(20)` | | `Low`, `Medium`, `High`, `Critical` |
| `support_channel` | `VARCHAR(50)` | | `Call Center 141`, `WhatsApp Support`, `Service Center Walk-in`, `MyHormuud App` |
| `complaint_status` | `VARCHAR(25)` | | `Resolved`, `Closed`, `Open`, `In Progress` |
| `resolution_hours` | `DECIMAL(6,1)` | | Hours to resolve (`NULL` for `Open` / `In Progress` tickets) |
| `satisfaction_score` | `TINYINT` | | Post-resolution CSAT rating (`1`–`5`, `NULL` if unresolved) |

---

## 6. `FactNetworkIncident` (260 Rows)
| Column Name | MySQL Data Type | Key | Description |
| :--- | :--- | :--- | :--- |
| `incident_id` | `INT` | PK | Unique outage ticket ID (`9001`–`9260`) |
| `date_key` | `INT` | FK | Links to `DimDate.date_key` |
| `region` | `VARCHAR(60)` | | Affected Somali region |
| `city` | `VARCHAR(60)` | | Affected city |
| `site_code` | `VARCHAR(30)` | | Simulated base station / node code (e.g., `HRM-BAN-214`) |
| `technology` | `VARCHAR(30)` | | `4G LTE`, `Fiber Backbone`, `3G`, `5G`, `2G Voice` |
| `root_cause` | `VARCHAR(100)` | | Technical fault cause (`Power Outage / Generator Fault`, `Fiber Cut`, etc.) |
| `incident_severity` | `VARCHAR(20)` | | `Minor`, `Major`, `Critical` |
| `downtime_hours` | `DECIMAL(6,2)` | | Duration of service outage in hours |
| `affected_customers_est` | `INT` | | Estimated subscribers impacted |
| `incident_status` | `VARCHAR(25)` | | `Restored`, `Monitoring`, `Active Outage` |
