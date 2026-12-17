# Power BI Desktop build and control totals

Use the CSV files in output after running pipeline.py. The sample directory contains only short extracts. These instructions and expressions have been checked against the exported schema. Desktop rendering and DAX evaluation still need validation.

## Import and relationships

1. In Power Query choose Manage Parameters → New Parameter. Set Folder to the absolute path to output as Text, with no trailing slash. Disable automatic relationship detection.
2. Create a blank query for each block below. Copy the corresponding block of model.m into Advanced Editor, including let through in Typed. Give it the exact table name. Apply and check row counts.
3. Load theme.json from View → Themes. Mark DimDate as a date table on date. Use month (YYYY-MM) for period charts and date for time intelligence. Disable automatic date hierarchies.
4. Create active single-direction relationships exactly as listed. Each lookup filters the fact on the same named column. Leave all other tables disconnected.
5. Add each expression in measures.dax separately with New measure. Use whole numbers for counts, two decimals for currency and percentages for ratios. Hide row_id and raw numeric IDs from default aggregation.

Tables in query order — DimSupplier, DimDate, FactInvoice, Orders, Receipts.

One | Many | Key
---|---|---
DimSupplier | FactInvoice | supplier
DimDate | FactInvoice | date

## Report canvas

Use 16:9. Place page title and slicers in the top strip, four cards below, two chart panels side by side and a drill-through table along the bottom. Add date and row_id to the table with Do not summarize. The figures below come from SQLite. Apply the stated filters before comparing. Use Reset filters before each page test.

Use vendor, status and warehouse slicers. The default import count includes undated invalid records. A calendar selection excludes them. Match rate is matched rows divided by all imports. Use invoice number for drill-through.

## 1. Executive Overview

Table **FactInvoice**. Filter — all rows.

Cards — Total invoice (927,067,191.79) · Total exposure (26,077,610.96) · Match rate (89.32%) · Total exceptions (4,680.00) · Total purchase (801,199,017.57).

Left panel — line chart with date on axis and Sum of invoice, exposure. Use the calendar axis. Exclude blank forecast periods for a demand comparison.

Right panel — column chart with status on axis and Count of row_id.

## 2. Reconciliation Analysis

Table **FactInvoice**. Filter — all rows.

Cards — Total exposure (26,077,610.96) · Total qty_gap (3,640.00) · Sum of rate_gap (130,000.00).

Left panel — bar chart with status on axis and Sum of exposure.

Right panel — bar chart with category on axis and Sum of qty_gap.

## 3. Supplier Performance

Table **FactInvoice**. Filter — all rows.

Cards — Total exceptions (4,680.00) · Match rate (89.32%) · Total exposure (26,077,610.96).

Left panel — bar chart with vendor on axis and Sum of exposure.

Right panel — bar chart with vendor on axis and Average of exceptions.

## 4. Financial Analysis

Table **FactInvoice**. Filter — all rows.

Cards — Total outstanding (278,977,721.15) · Total exposure (26,077,610.96) · Total invoice (927,067,191.79).

Left panel — bar chart with age on axis and Sum of outstanding.

Right panel — line chart with date on axis and Sum of exposure. Use the calendar axis. Exclude blank forecast periods for a demand comparison.

## 5. Exception Management

Table **FactInvoice**. Filter — exceptions=1.

Cards — Total exceptions (4,680.00) · Total exposure (26,077,610.96).

Left panel — bar chart with status on axis and Sum of exposure.

Right panel — bar chart with warehouse on axis and Sum of exceptions.

## 6. Data Quality

Table **FactInvoice**. Filter — status in ('Invalid','Reimport','No order','No receipt').

Cards — Total exceptions (2,600.00).

Left panel — column chart with status on axis and Count of row_id.

Right panel — bar chart with category on axis and Sum of exceptions.

## Refresh

Rebuild the pipeline with Excel closed, refresh all queries, confirm the source filter and compare these totals. When the numbers differ, check calendar scope, relationship direction and hidden visual filters first.
