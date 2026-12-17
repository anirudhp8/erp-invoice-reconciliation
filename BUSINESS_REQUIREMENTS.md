# Decision and acceptance criteria

Review accounts payable exceptions across orders, receipts and supplier invoices before releasing payments.

Primary user is the payables manager. Review Executive Overview, Reconciliation Analysis, Supplier Performance, Financial Analysis, Exception Management, Data Quality. Export supporting rows before taking action.

Acceptance requires agreement with the independent expected labels, zero reimport value and split deliveries matched once.

The error injection follows a fixed pattern that correlates with supplier and warehouse IDs. Rates cannot be extrapolated. The sample assumes one line per invoice ID and credits are reviewed separately. Extend to multi-line documents and effective-dated tax rules before operational use.