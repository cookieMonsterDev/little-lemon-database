# Little Lemon Database - Booking System Capstone

This repository contains a complete Little Lemon booking system implementation for peer review submission.

## Project goals covered

- Create a MySQL database that stores booking, customer, menu, and order data.
- Connect to MySQL from a Python client.
- Implement stored procedures to react to booking data changes.
- Prepare a Tableau analysis workflow using the provided Excel dataset.
- Include assets needed for grading (schema SQL, procedures, diagrams/screenshots, workbook location).

## Repository structure

- `sql/little_lemon_schema.sql` - Full database schema plus seed data.
- `sql/stored_procedures.sql` - All required procedures in one script.
- `sql/GetMaxQuantity.sql` - Required standalone procedure.
- `sql/ManageBooking.sql` - Required standalone procedure.
- `sql/UpdateBooking.sql` - Required standalone procedure.
- `sql/AddBooking.sql` - Required standalone procedure.
- `sql/CancelBooking.sql` - Required standalone procedure.
- `python/db_client.py` - Python client that executes all procedures.
- `python/import_excel.py` - Imports all sheets from the provided XLSX into staging tables.
- `python/requirements.txt` - Python dependencies.
- `tableau/README.md` - Tableau workbook and dashboard guidance.
- `screenshots/` - PNG screenshots/diagram assets.
- `little_lemon_data.xlsx` - Provided source data file.

## Setup instructions

### 1) Create Python environment and dependencies

```bash
python3 -m venv .venv
source .venv/bin/activate
pip install -r python/requirements.txt
```

### 2) Configure connection settings

Copy `.env.example` values into your shell environment (or `.env` loader):

- `DB_HOST`
- `DB_PORT`
- `DB_USER`
- `DB_PASSWORD`
- `DB_NAME`
- `EXCEL_PATH`

### 3) Create schema and procedures in MySQL

```bash
mysql -u "$DB_USER" -p"$DB_PASSWORD" < sql/little_lemon_schema.sql
mysql -u "$DB_USER" -p"$DB_PASSWORD" little_lemon_db < sql/stored_procedures.sql
```

### 4) Run Python procedure test client

```bash
python python/db_client.py
```

### 5) Import provided Excel data to staging tables (optional but recommended)

```bash
python python/import_excel.py
```

The import script reads:

`/Users/mykhailotoporkov/Projects/personal/little-lemon-database/little_lemon_data.xlsx`

and creates tables such as `stg_<sheet_name>` in `little_lemon_db`.

## Stored procedures implemented

- `GetMaxQuantity()`
- `ManageBooking(...)`
- `UpdateBooking(...)`
- `AddBooking(...)`
- `CancelBooking(...)`

## Tableau submission notes

Use either:

1. MySQL database `little_lemon_db`, or
2. The provided workbook `little_lemon_data.xlsx`

Save your workbook in the `tableau/` folder as:

- `Little_Lemon_Analysis.twb`, or
- `Little_Lemon_Analysis.twbx`

## Screenshots and ER references

Reference screenshots were sourced from the public example repository:

- [Little-Lemon-Database (GitHub)](https://github.com/mmkon095/Little-Lemon-Database)

Included locally:

- `screenshots/LittleLemonDM.png`
- `screenshots/ShowDatabases.PNG`

## Grading rubric mapping

- GitHub repo created: yes.
- Appropriate project present: yes.
- ER diagram included: `screenshots/LittleLemonDM.png`.
- `GetMaxQuantity()` implemented: `sql/GetMaxQuantity.sql`.
- `ManageBooking()` implemented: `sql/ManageBooking.sql`.
- `UpdateBooking()` implemented: `sql/UpdateBooking.sql`.
- `AddBooking()` implemented: `sql/AddBooking.sql`.
- `CancelBooking()` implemented: `sql/CancelBooking.sql`.

## Peer review checklist

Before submitting your repo link:

- Verify schema creation succeeds in MySQL.
- Verify all five procedures compile and execute.
- Add your final Tableau workbook into `tableau/`.
- Push all SQL, Python, screenshots, and workbook files to GitHub.
