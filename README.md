# ERP Invoice Reconciliation and Financial Analytics System

Review accounts payable exceptions across orders, receipts and supplier invoices before releasing payments. 53,560 imported rows covering 53,040 invoice IDs, including credits and cancellations, from 120 suppliers across 24 months.

**Three-way matching · AP ageing · duplicate checks**  
Python 3.11 · pandas · NumPy · SQLite · SQL Server · Streamlit · Plotly · Excel · Power BI assets

![Overview of the running application](docs/screenshots/01.png)

## What the data shows

47,840 rows matched and 520 duplicate invoices were flagged. Potential pre-tax exposure totals INR 26,077,610.96. Verify the supporting documents before adjusting payables.

Trace INV-3 through the receipt and order details. Compare it with split billing on INV-8. [Review the calculations](BUSINESS_INSIGHTS.md).

## Quick start

From the repository root in PowerShell with Python 3.11 installed, run

~~~powershell
.\setup.ps1
.\run_tests.ps1
.\run_dashboard.ps1
~~~

Open [the local dashboard](http://127.0.0.1:8501) and stop with Ctrl+C. Setup installs into .venv and builds the offline demo. Run **.\run_pipeline.ps1** to refresh output/analysis.db, CSV exports and output/report.xlsx. Close Excel first. 

## How it works

CSV invoices, a supplier workbook and an SQLite ledger feed a cumulative order-line match. Receipts are aggregated before joins. The pipeline writes a keyed SQLite database for Streamlit and exports analysis tables for Excel and Power BI.

![Exception Management](docs/screenshots/05.png)

## Validation and scope

Run the business-rule and schema tests after generating the synthetic data. [Page gallery](docs/screenshots/)

The error injection follows a fixed pattern that correlates with supplier and warehouse IDs. Rates cannot be extrapolated. The sample assumes one line per invoice ID and credits are reviewed separately. Extend to multi-line documents and effective-dated tax rules before operational use. Native Power BI rendering remains unverified.

[Setup](SETUP_GUIDE.md) · [Architecture](ARCHITECTURE.md) · [Data model](DATABASE_DESIGN.md) · [Dictionary](DATA_DICTIONARY.md) · [KPI rules](KPI_DEFINITIONS.md) · [SQLite queries](analytics.sql) · [SQL Server queries](analytics_sqlserver.sql) · [Power BI build](POWER_BI_STEP_BY_STEP.md) · [Excel reporting](ADVANCED_EXCEL_GUIDE.md)

[Aniruddh Pandey](https://github.com/anirudhp8)
