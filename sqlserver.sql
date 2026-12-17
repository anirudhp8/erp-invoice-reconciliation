CREATE DATABASE [DemoFactInvoice];
GO
USE [DemoFactInvoice];
GO
CREATE TABLE [DimSupplier] (
  [supplier] BIGINT UNIQUE,
  [vendor] NVARCHAR(200),
  [row_id] BIGINT PRIMARY KEY
);
CREATE TABLE [DimDate] (
  [date] DATE UNIQUE,
  [year] BIGINT,
  [month] NVARCHAR(200),
  [row_id] BIGINT PRIMARY KEY
);
CREATE TABLE [FactInvoice] (
  [line] BIGINT,
  [supplier] BIGINT REFERENCES [DimSupplier]([supplier]),
  [number] NVARCHAR(200),
  [date] DATE REFERENCES [DimDate]([date]),
  [due] NVARCHAR(200),
  [billed] BIGINT,
  [price] BIGINT,
  [payment] NVARCHAR(200),
  [id] BIGINT,
  [gst] BIGINT,
  [amount] BIGINT,
  [po] BIGINT,
  [item] BIGINT,
  [description] NVARCHAR(MAX),
  [category] NVARCHAR(200),
  [warehouse] BIGINT,
  [ordered] BIGINT,
  [rate] BIGINT,
  [order_date] NVARCHAR(200),
  [received] BIGINT,
  [vendor] NVARCHAR(200),
  [status] NVARCHAR(200),
  [limit_qty] BIGINT,
  [cumulative] BIGINT,
  [qty_gap] BIGINT,
  [rate_gap] BIGINT,
  [exposure] FLOAT,
  [invoice] FLOAT,
  [purchase] FLOAT,
  [outstanding] FLOAT,
  [days] BIGINT,
  [age] NVARCHAR(200),
  [matched] BIGINT,
  [exceptions] BIGINT,
  [row_id] BIGINT PRIMARY KEY
);
CREATE INDEX ix_FactInvoice ON [FactInvoice]([date]);
CREATE TABLE [Orders] (
  [line] BIGINT,
  [po] BIGINT,
  [item] BIGINT,
  [description] NVARCHAR(MAX),
  [category] NVARCHAR(200),
  [warehouse] BIGINT,
  [supplier] BIGINT,
  [ordered] BIGINT,
  [rate] BIGINT,
  [order_date] NVARCHAR(200),
  [row_id] BIGINT PRIMARY KEY
);
CREATE TABLE [Receipts] (
  [line] BIGINT,
  [received] BIGINT,
  [receipt_date] NVARCHAR(200),
  [receipt] BIGINT,
  [row_id] BIGINT PRIMARY KEY
);
GO
CREATE VIEW dbo.overview AS SELECT * FROM dbo.[FactInvoice];
GO
CREATE PROCEDURE dbo.ReviewPeriod @start DATE,@stop DATE AS SELECT * FROM dbo.overview WHERE [date]>=@start AND [date]<@stop;
GO

