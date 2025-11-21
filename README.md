# ZeptoProject (SQL Server / SSMS 20)

> SQL dump and import helper for the Zepto project — prepared for Microsoft SQL Server and SQL Server Management Studio (SSMS 20).

## Overview

This repository contains the original SQL dump file and helper files to import and inspect the dump using **Microsoft SQL Server** and **SSMS 20**.

**Included**
- `Zepto_project.sql` — original SQL dump provided by the project owner.
- `README.md` — this file.
- `docker-compose.yml` — optional local SQL Server service for quick testing (auto-runs the script).
- `.gitignore` — suggested ignore rules.

> **Note:** My initial automated scan did **not** find `CREATE TABLE` patterns in the dump (it may be a data-only dump or use a dialect not matched by the parser). If you expect schema (`CREATE TABLE`) statements but don’t see them when opening the file, inspect the top of `Zepto_project.sql` in SSMS.

---

## How to open and run the SQL dump in SSMS 20

### Option A — Open & run in SSMS (recommended)
1. Open **SQL Server Management Studio (SSMS) 20**.
2. Connect to your SQL Server instance.
3. From the menu: **File → Open → File...** and select `Zepto_project.sql`.
   - If you have the file locally elsewhere, open that instead (e.g., `/mnt/data/Zepto_project.sql`).
4. Make sure the correct target database is selected in the SSMS toolbar, or add a `USE <YourDatabase>;` line at the top of the file.
5. Click **Execute** (F5). Large scripts can take time — SSMS will show progress/errors in Messages.

### Option B — Using `sqlcmd` (command-line)
```bash
# Run against a local server:
sqlcmd -S localhost -U SA -P 'Your_password1' -i Zepto_project.sql
# Replace password and server name as needed.
