# Retail Sales & Revenue Performance Analysis (MySQL & MS Excel)

## Project Overview
An end-to-end retail data analytics project analyzing 240+ customer orders across 4 normalized relational tables (`Customers`, `Products`, `Orders`, `Order_Details`). The project focuses on data cleaning, cross-platform data reconciliation between MySQL and MS Excel, SQL business analysis, and interactive KPI dashboard reporting.

## Repository Structure
* `Dataset_and_Excel/` – Cleaned multi-tab Excel workbook containing raw tables, `VLOOKUP`-enriched master dataset, Pivot Tables, and interactive Executive Dashboard.
* `SQL_Scripts/` – Complete MySQL script (`retail_sales_analysis.sql`) covering data reconciliation, Joins, CTEs, Subqueries, and Window Functions (`LAG`, `DENSE_RANK`).
* `Dashboard_Outputs/` – High-resolution visual export of the Excel Executive Dashboard.

## Key Business Insights & Findings
* **Overall Performance:** Generated **₹16,96,973** in total revenue and **₹4,22,608** in net profit across **364 line items (240 unique orders)**, achieving a **24.9% overall profit margin**.
* **Data Reconciliation:** Verified 100% consistency between raw MySQL relational tables and Excel Pivot summaries prior to reporting.
* **Regional & Category Leaders:** North and East regions led revenue generation, while Electronics and Furniture drove the largest category revenue shares.
* **Top Products:** Identified top revenue-generating items (including Study Desk and Office Chair) using `DENSE_RANK()` window functions and flagged low-margin items for pricing review.

## Tools & Skills Demonstrated
* **Database & SQL:** MySQL (Multi-table Joins, CTEs, Subqueries, `LAG()`, `DENSE_RANK()`, Data Reconciliation)
* **Spreadsheet & BI:** Microsoft Excel (`VLOOKUP`, Structured Tables, Pivot Tables, Pivot Charts, KPI Cards)

## Author
* **Nandam Bhagyavathi** – Data Analyst | MCA Graduate
* **LinkedIn:** [linkedin.com/in/bhagyavathi-nandam-9b9990234](https://www.linkedin.com/in/bhagyavathi-nandam-9b9990234)
* **Email:** nandambhagya28@gmail.com
