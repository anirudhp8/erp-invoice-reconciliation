# From source to report

1. Read config.json and prepare CSV invoices, SQLite orders and receipts, and an Excel supplier directory.
2. In model.py build typed DataFrames and apply the rules below.
3. In pipeline.py create keyed tables, insert dimensions before facts, index dates and export CSVs. Check referential integrity with test_schema.py.
4. Review output/report.xlsx and in a disposable clean offline clone, run assets.py to refresh documentation and sample extracts from the demo only.

Invoice ID identifies a source posting. The business key combines supplier, normalized invoice number and order line. Repeated IDs take precedence over business duplicates. The simulator orders postings in matching sequence. Credits are separate negative postings. Reimports, invalid rows and cancellations have zero recognized invoice amount.

Group receipts by line before merging. Match accepted positive quantities cumulatively against the smaller of ordered and received units. Compare cumulative excess with units tolerance and absolute rate gap with paise tolerance. Only the excess attributable to this row enters exposure. Value those units at billed price and apply positive price variance only to remaining units. A duplicate or absent order or receipt contributes its full pre-tax amount once. Exposure is a review estimate. Missing evidence alone cannot prove loss.

Price, rate, rate_gap, GST and amount are paise. Invoice, purchase, outstanding and exposure are INR. Illustrative GST is 18% rounded to paise. Purchase value belongs to the first import for each line. Match rate divides matched rows by all imports. Exception counts omit credits and cancellations. Age is days from due date at the configured cut-off. Filter Open to review payment ageing. Compare supplier exception shares alongside volumes.

The generator only initializes missing invoice input. Keep the original ERP database, invoice CSV and vendor workbook together. truth.csv is reserved for tests.