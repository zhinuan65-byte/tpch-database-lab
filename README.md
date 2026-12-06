# TPC-H Database Lab

This repository contains the SQL scripts and report checklist for the TPC-H database lab.

## Run order

1. Run `sql/01_schema.sql` once in MySQL 8.0+.
2. Run `sql/02_seed_data.sql`.
3. Run `sql/03_required_tasks.sql`, executing the intentionally invalid statements one at a time for screenshots.
4. Run or capture the chosen weekly exploration statements in `sql/04_weekly_exploration.sql`.
5. Put screenshots in `screenshots/` and complete `docs/REPORT_TEMPLATE.md` before exporting it to PDF.

Do not run the intentional error statements as one batch: they are commented out so the main script can complete.
