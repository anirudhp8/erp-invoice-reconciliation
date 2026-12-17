# Field reference

See KPI_DEFINITIONS.md for derived values. Types refer to SQL Server imports. row_id identifies a row within a refresh.

## DimSupplier · 120 rows

Field | Storage | Example
---|---|---
supplier | BIGINT | 0
vendor | NVARCHAR(200) | Industries 000
row_id | BIGINT | 0
## DimDate · 731 rows

Field | Storage | Example
---|---|---
date | DATE | 2024-01-01
year | BIGINT | 2024
month | NVARCHAR(200) | 2024-01
row_id | BIGINT | 0
## FactInvoice · 53560 rows

Field | Storage | Example
---|---|---
line | BIGINT | 0
supplier | BIGINT | 0
number | NVARCHAR(200) | INV-0
date | DATE | 2024-01-06
due | NVARCHAR(200) | 2024-02-05
billed | BIGINT | 64
price | BIGINT | 4185
payment | NVARCHAR(200) | Paid
id | BIGINT | 0
gst | BIGINT | 48211
amount | BIGINT | 316051
po | BIGINT | 0.0
item | BIGINT | 35.0
description | NVARCHAR(MAX) | Component 35
category | NVARCHAR(200) | Plastic
warehouse | BIGINT | 0.0
ordered | BIGINT | 64
rate | BIGINT | 4185
order_date | NVARCHAR(200) | 2024-01-01 00:00:00
received | BIGINT | 64
vendor | NVARCHAR(200) | Industries 000
status | NVARCHAR(200) | Matched
limit_qty | BIGINT | 64
cumulative | BIGINT | 64
qty_gap | BIGINT | 0
rate_gap | BIGINT | 0
exposure | FLOAT | 0.0
invoice | FLOAT | 3160.51
purchase | FLOAT | 2678.4
outstanding | FLOAT | 0.0
days | BIGINT | 695
age | NVARCHAR(200) | 91+
matched | BIGINT | 1
exceptions | BIGINT | 0
row_id | BIGINT | 0
## Orders · 51480 rows

Field | Storage | Example
---|---|---
line | BIGINT | 0
po | BIGINT | 0
item | BIGINT | 35
description | NVARCHAR(MAX) | Component 35
category | NVARCHAR(200) | Plastic
warehouse | BIGINT | 0
supplier | BIGINT | 0
ordered | BIGINT | 64
rate | BIGINT | 4185
order_date | NVARCHAR(200) | 2024-01-01 00:00:00
row_id | BIGINT | 0
## Receipts · 52000 rows

Field | Storage | Example
---|---|---
line | BIGINT | 0
received | BIGINT | 64
receipt_date | NVARCHAR(200) | 2024-01-04 00:00:00
receipt | BIGINT | 0
row_id | BIGINT | 0
