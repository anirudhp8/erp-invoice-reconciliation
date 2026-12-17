CREATE TABLE DimSupplier ("supplier" INTEGER UNIQUE, "vendor" TEXT, "row_id" INTEGER PRIMARY KEY);
CREATE TABLE DimDate ("date" TEXT UNIQUE, "year" INTEGER, "month" TEXT, "row_id" INTEGER PRIMARY KEY);
CREATE INDEX dt_DimDate ON DimDate(date);
CREATE TABLE FactInvoice ("line" INTEGER, "supplier" INTEGER REFERENCES DimSupplier("supplier"), "number" TEXT, "date" TEXT REFERENCES DimDate("date"), "due" TEXT, "billed" INTEGER, "price" INTEGER, "payment" TEXT, "id" INTEGER, "gst" INTEGER, "amount" INTEGER, "po" REAL, "item" REAL, "description" TEXT, "category" TEXT, "warehouse" REAL, "ordered" INTEGER, "rate" INTEGER, "order_date" TEXT, "received" INTEGER, "vendor" TEXT, "status" TEXT, "limit_qty" INTEGER, "cumulative" INTEGER, "qty_gap" INTEGER, "rate_gap" INTEGER, "exposure" REAL, "invoice" REAL, "purchase" REAL, "outstanding" REAL, "days" INTEGER, "age" TEXT, "matched" INTEGER, "exceptions" INTEGER, "row_id" INTEGER PRIMARY KEY);
CREATE INDEX dt_FactInvoice ON FactInvoice(date);
CREATE TABLE Orders ("line" INTEGER, "po" INTEGER, "item" INTEGER, "description" TEXT, "category" TEXT, "warehouse" INTEGER, "supplier" INTEGER, "ordered" INTEGER, "rate" INTEGER, "order_date" TEXT, "row_id" INTEGER PRIMARY KEY);
CREATE TABLE Receipts ("line" INTEGER, "received" INTEGER, "receipt_date" TEXT, "receipt" INTEGER, "row_id" INTEGER PRIMARY KEY);
CREATE VIEW overview AS SELECT * FROM FactInvoice;
