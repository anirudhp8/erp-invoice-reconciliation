# Local architecture

```mermaid
flowchart LR
  A["CSV invoices, SQLite orders and receipts, and an Excel supplier directory"] --> B["model.py"] --> C["pipeline.py"]
  C --> D[(SQLite)] --> E[Streamlit]
  C --> F[Excel]
  C --> G[CSV for Power BI]
```

Data access stays in the pipeline. app.py reads a database snapshot keyed by file modification time. reporting.py builds independent Excel sheets. A temporary database is promoted after the relational load succeeds. CSVs and workbook publish separately, so check all outputs after an interrupted run.

FactInvoice represents one incoming invoice line including reimports. Orders has one row per line. Receipts has one per receipt. These two source tables are for drill-through by line, never join both directly to invoice detail. DimSupplier has one row per supplier and DimDate one per day.