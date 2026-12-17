// DimSupplier
let
  Raw = Csv.Document(File.Contents(Folder & "/DimSupplier.csv"), [Delimiter=",", Encoding=65001, QuoteStyle=QuoteStyle.Csv]),
  Headers = Table.PromoteHeaders(Raw),
  NonBlank = Table.ReplaceValue(Headers,"",null,Replacer.ReplaceValue,Table.ColumnNames(Headers)),
  Typed = Table.TransformColumnTypes(NonBlank, {{"supplier", Int64.Type}, {"vendor", type text}, {"row_id", Int64.Type}}, "en-US")
in Typed

// DimDate
let
  Raw = Csv.Document(File.Contents(Folder & "/DimDate.csv"), [Delimiter=",", Encoding=65001, QuoteStyle=QuoteStyle.Csv]),
  Headers = Table.PromoteHeaders(Raw),
  NonBlank = Table.ReplaceValue(Headers,"",null,Replacer.ReplaceValue,Table.ColumnNames(Headers)),
  Typed = Table.TransformColumnTypes(NonBlank, {{"date", type date}, {"year", Int64.Type}, {"month", type text}, {"row_id", Int64.Type}}, "en-US")
in Typed

// FactInvoice
let
  Raw = Csv.Document(File.Contents(Folder & "/FactInvoice.csv"), [Delimiter=",", Encoding=65001, QuoteStyle=QuoteStyle.Csv]),
  Headers = Table.PromoteHeaders(Raw),
  NonBlank = Table.ReplaceValue(Headers,"",null,Replacer.ReplaceValue,Table.ColumnNames(Headers)),
  Typed = Table.TransformColumnTypes(NonBlank, {{"line", Int64.Type}, {"supplier", Int64.Type}, {"number", type text}, {"date", type date}, {"due", type date}, {"billed", Int64.Type}, {"price", Int64.Type}, {"payment", type text}, {"id", Int64.Type}, {"gst", Int64.Type}, {"amount", Int64.Type}, {"po", Int64.Type}, {"item", Int64.Type}, {"description", type text}, {"category", type text}, {"warehouse", Int64.Type}, {"ordered", Int64.Type}, {"rate", Int64.Type}, {"order_date", type date}, {"received", Int64.Type}, {"vendor", type text}, {"status", type text}, {"limit_qty", Int64.Type}, {"cumulative", Int64.Type}, {"qty_gap", Int64.Type}, {"rate_gap", Int64.Type}, {"exposure", type number}, {"invoice", type number}, {"purchase", type number}, {"outstanding", type number}, {"days", Int64.Type}, {"age", type text}, {"matched", Int64.Type}, {"exceptions", Int64.Type}, {"row_id", Int64.Type}}, "en-US")
in Typed

// Orders
let
  Raw = Csv.Document(File.Contents(Folder & "/Orders.csv"), [Delimiter=",", Encoding=65001, QuoteStyle=QuoteStyle.Csv]),
  Headers = Table.PromoteHeaders(Raw),
  NonBlank = Table.ReplaceValue(Headers,"",null,Replacer.ReplaceValue,Table.ColumnNames(Headers)),
  Typed = Table.TransformColumnTypes(NonBlank, {{"line", Int64.Type}, {"po", Int64.Type}, {"item", Int64.Type}, {"description", type text}, {"category", type text}, {"warehouse", Int64.Type}, {"supplier", Int64.Type}, {"ordered", Int64.Type}, {"rate", Int64.Type}, {"order_date", type date}, {"row_id", Int64.Type}}, "en-US")
in Typed

// Receipts
let
  Raw = Csv.Document(File.Contents(Folder & "/Receipts.csv"), [Delimiter=",", Encoding=65001, QuoteStyle=QuoteStyle.Csv]),
  Headers = Table.PromoteHeaders(Raw),
  NonBlank = Table.ReplaceValue(Headers,"",null,Replacer.ReplaceValue,Table.ColumnNames(Headers)),
  Typed = Table.TransformColumnTypes(NonBlank, {{"line", Int64.Type}, {"received", Int64.Type}, {"receipt_date", type date}, {"receipt", Int64.Type}, {"row_id", Int64.Type}}, "en-US")
in Typed
