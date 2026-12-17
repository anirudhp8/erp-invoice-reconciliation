# Local setup

Use Python 3.11 from the repository root in Windows PowerShell. Setup installs dependencies into .venv and creates output when absent.

```powershell
.\setup.ps1
.\run_tests.ps1
.\run_dashboard.ps1
```

Open http://127.0.0.1:8501 and stop with Ctrl+C. To refresh the generated database, CSV files and report run .\run_pipeline.ps1 with report.xlsx closed. Keep personal files outside output. Do not start overlapping refreshes.

The generator only initializes missing invoice input. Keep the original ERP database, invoice CSV and vendor workbook together. truth.csv is reserved for tests.

## Optional SQL Server validation

Use Windows Authentication in SSMS on a development instance. Run sqlserver.sql only if its dedicated demo database does not already exist. Stop on any create error. Import output CSVs with UTF-8 and header-based mapping following table creation order. Map empty foreign keys to NULL. Verify SELECT COUNT(*) FROM dbo.overview against the main export and execute analytics_sqlserver.sql. Run `EXEC dbo.ReviewPeriod @start='20250101', @stop='20250201'` and compare to January 2025. End dates are exclusive.
