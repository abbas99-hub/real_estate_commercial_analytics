# SQL Server staging scripts

These scripts are optional for users who want to stage the clean CSV files in SQL Server before connecting Power BI.

- `01_create_staging_tables.sql` creates 27 `stg` landing tables based on the actual CSV headers. Columns are `NVARCHAR(MAX)` to preserve source text during landing.
- `02_data_quality_checks.sql` contains sample SQL Server checks for the three known failed business rules and financial allocation controls.

The staging DDL is not a typed production warehouse schema. Create typed curated tables or views after validating formats and business rules. Update file paths and import commands for your SQL Server environment.
