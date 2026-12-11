# Hormuud Telecom Data Analytics & Business Intelligence Portfolio Project

**Author:** Hassan Daahir Ahmed  
**Tech Stack:** MySQL 8.0 | Microsoft Power BI Desktop (DAX & Star Schema) | Microsoft Excel  
**GitHub:** [shuuriyow/hormuud-telecom-bi-portfolio](https://github.com/shuuriyow/hormuud-telecom-bi-portfolio)  

> **Data Disclosure:** All datasets in this repository (`Hormuud_Telecom_BI_Portfolio/01_Data/*.csv`) are **synthetic simulated records** modeled on the Somali telecommunications sector (using USD pricing, EVC Plus / USSD `*141#` payment channels, and Somali regional hubs). They do **not** represent confidential or actual proprietary operational data of Hormuud Telecom Somalia.

---

## 1. Project Overview
This end-to-end Business Intelligence portfolio project demonstrates how relational SQL data warehousing and interactive Power BI reporting support commercial, customer experience, and network operations decisions in a Somali telecommunications environment.

### Business Areas Analyzed
1. **Executive Revenue & Sales Analytics:** Track completed USD revenue, transaction volume, average basket size, and monthly growth trends across 2024–2026.
2. **Product & Bundle Performance:** Evaluate prepaid, postpaid, and enterprise data/combo packages (`Anfac`, `Maalinle`, `Xirmo`, `Fiber/4G Home`).
3. **Customer Segmentation & Behavior:** Analyze subscriber activity status, regional ARPU, and channel adoption (`EVC Plus Mobile Money`, `USSD *141#`, `MyHormuud App`, `Authorized Agent`).
4. **Customer Experience (CX) & SLA Tracking:** Monitor support ticket volume, unresolved backlog, Mean Time to Resolution (MTTR), and post-resolution CSAT scores.
5. **Network Infrastructure Reliability:** Identify regional outage hotspots, downtime hours by radio/backbone technology, and primary root causes.

---

## 2. Star-Schema Data Model

```text
                        +---------------+
                        |   DimDate     |
                        | (1,096 rows)  |
                        +-------+-------+
                                | 1
          +---------------------+---------------------+
          | *                   | *                   | *
+---------v---------+  +--------v--------+  +---------v-----------+
|  FactTransaction  |  |  FactComplaint  |  | FactNetworkIncident |
|  (30,000 rows)    |  |  (1,400 rows)   |  |     (260 rows)      |
+----+---------+----+  +--------+--------+  +---------------------+
     | *       | *              | *
     | 1       | 1              | 1
+----v----+ +--v----------------+---+
|DimBundle| |     DimCustomer       |
| (8 rows)| |    (5,000 rows)       |
+---------+ +-----------------------+
