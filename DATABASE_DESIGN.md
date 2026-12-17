# Relationships

FactInvoice represents one incoming invoice line including reimports. Orders has one row per line. Receipts has one per receipt. These two source tables are for drill-through by line, never join both directly to invoice detail. DimSupplier has one row per supplier and DimDate one per day.

```mermaid
erDiagram
    DimSupplier ||--o{ FactInvoice : "supplier"
    DimDate ||--o{ FactInvoice : "date"
```

Filter from the unique dimension to the many side. Keep unmapped and invalid rows visible. SQLite uses row_id unique indexes and date indexes. The SQL Server import schema enforces the illustrated dimension references. Load dimensions first in script order. Use a fresh database and map CSV headers explicitly. Compare an indexed date range to filtering on YEAR(date) in the actual plan. Avoid functions on indexed columns.
