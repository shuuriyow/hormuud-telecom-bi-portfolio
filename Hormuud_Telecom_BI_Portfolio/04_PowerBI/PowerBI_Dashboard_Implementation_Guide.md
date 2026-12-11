# Power BI Desktop Implementation Guide
**Project:** Hormuud Telecom Data Analytics & Business Intelligence Portfolio (Simulated Data)

---

## 1. Connecting MySQL 8.0 (`HormuudTelecomBI`) to Power BI Desktop
1. Open **Power BI Desktop**.
2. Click **Get Data** > **More...** > **Database** > **MySQL database** > **Connect**.
3. Enter connection details:
   - **Server:** `localhost` (or `127.0.0.1:3306`)
   - **Database:** `HormuudTelecomBI`
4. Select **Database** authentication on the left panel, enter your MySQL `root` username and password, and click **Connect**.
   - *(Note: If Power BI prompts for the MySQL Connector/NET driver, install Oracle MySQL Connector/NET or import the CSV files directly from `01_Data/` as a fallback—column names and data types are 100% identical).*
5. In the **Navigator** window, select all six tables:
   - `DimDate`, `DimBundle`, `DimCustomer`, `FactTransaction`, `FactComplaint`, `FactNetworkIncident`
6. Click **Load**.

---

## 2. Recommended Star-Schema Data Model & Relationships
Open the **Model view** in Power BI Desktop and verify/configure the following **One-to-Many (`1:*`)** single-direction relationships:

| From Table (One Side) | From Column | To Table (Many Side) | To Column | Cardinality | Cross-Filter Direction |
| :--- | :--- | :--- | :--- | :--- | :--- |
| `DimDate` | `date_key` | `FactTransaction` | `date_key` | 1 : * | Single |
| `DimDate` | `date_key` | `FactComplaint` | `date_key` | 1 : * | Single |
| `DimDate` | `date_key` | `FactNetworkIncident` | `date_key` | 1 : * | Single |
| `DimCustomer` | `customer_id` | `FactTransaction` | `customer_id` | 1 : * | Single |
| `DimCustomer` | `customer_id` | `FactComplaint` | `customer_id` | 1 : * | Single |
| `DimBundle` | `bundle_id` | `FactTransaction` | `bundle_id` | 1 : * | Single |

> **Important Modeling Tip:** Mark `DimDate` as your official Date Table (**Table tools** > **Mark as date table** > select `full_date`) and sort `month_name` by `month_number` so charts display January–December chronologically.

---

## 3. Creating the Dedicated Measures Table
1. On the **Home** ribbon, click **Enter Data**.
2. Leave the table empty, name it `_Measures`, and click **Load**.
3. Create each DAX measure from `04_PowerBI/Hormuud_Telecom_DAX_Measures.dax` inside `_Measures`, then delete the blank `Column1`.

---

## 4. Four-Page Dashboard Blueprint

### Page 1: Executive Overview
* **Global Slicers (Top Header):** `DimDate[year]`, `DimCustomer[region]`, `DimBundle[bundle_category]`
* **KPI Cards (Top Row):**
  1. `Total Revenue` (Format: `$#,##0.00`)
  2. `Total Transactions` (Format: `#,##0`)
  3. `Unique Customers` (Format: `#,##0`)
  4. `Average Revenue Per Transaction` (Format: `$#,##0.00`)
* **Visuals:**
  1. **Monthly Revenue Trend:** Line Chart — X-Axis: `DimDate[year_month]`, Y-Axis: `[Total Revenue]`.
  2. **Revenue by Region:** Clustered Bar Chart — Y-Axis: `DimCustomer[region]`, X-Axis: `[Total Revenue]`.
  3. **Best Performing Bundles:** Clustered Bar Chart — Y-Axis: `DimBundle[bundle_name]`, X-Axis: `[Total Revenue]`, Tooltips: `[Completed Transactions]`.
  4. **Payment Channel Share:** Donut Chart — Legend: `FactTransaction[payment_channel]`, Values: `[Total Revenue]`.

### Page 2: Customer Analytics
* **KPI Cards:** `Total Registered Customers`, `Active Customers`, `Inactive Customers`, `ARPU (USD)`
* **Visuals:**
  1. **Customer Segmentation Distribution:** Donut Chart — Legend: `DimCustomer[customer_segment]`, Values: `[Total Registered Customers]`.
  2. **Active vs. Inactive Customers by Region:** 100% Stacked Bar Chart — Y-Axis: `DimCustomer[region]`, Legend: `DimCustomer[account_status]`, Values: `[Total Registered Customers]`.
  3. **Revenue by Customer Segment:** Clustered Column Chart — X-Axis: `DimCustomer[customer_segment]`, Y-Axis: `[Total Revenue]`.
  4. **Customer Purchasing Behavior Matrix:** Matrix Visual — Rows: `DimCustomer[customer_segment]`, Columns: `DimBundle[bundle_category]`, Values: `[Completed Transactions]`, `[Avg Purchases Per Buyer]`.

### Page 3: Customer Experience
* **KPI Cards:** `Total Complaints`, `Open Complaints`, `Average Resolution Time (Hrs)`, `Average CSAT Score`
* **Visuals:**
  1. **Complaints by Type and Severity:** Stacked Bar Chart — Y-Axis: `FactComplaint[complaint_type]`, Legend: `FactComplaint[severity]`, X-Axis: `[Total Complaints]`.
  2. **Monthly Complaint Volume & Resolution Trend:** Line and Clustered Column Chart — X-Axis: `DimDate[year_month]`, Column Y-Axis: `[Total Complaints]`, Line Y-Axis: `[Average Resolution Time (Hrs)]`.
  3. **Support Channel Performance:** Table Visual — Columns: `FactComplaint[support_channel]`, `[Total Complaints]`, `[Open Complaints]`, `[Average Resolution Time (Hrs)]`, `[Average CSAT Score]`.

### Page 4: Network Performance
* **KPI Cards:** `Total Network Incidents`, `Total Downtime Hours`, `Average MTTR (Hrs)`, `Total Impacted Subscribers`
* **Visuals:**
  1. **Incidents & Downtime by Technology:** Clustered Column Chart — X-Axis: `FactNetworkIncident[technology]`, Y-Axis: `[Total Downtime Hours]`, Tooltips: `[Total Network Incidents]`.
  2. **Network Performance by Region:** Matrix / Table Visual — Rows: `FactNetworkIncident[region]`, Values: `[Total Network Incidents]`, `[Total Downtime Hours]`, `[Average MTTR (Hrs)]`, `[Total Impacted Subscribers]`.
  3. **Root Cause Breakdown:** Treemap or Horizontal Bar Chart — Category: `FactNetworkIncident[root_cause]`, Values: `[Total Downtime Hours]`.
