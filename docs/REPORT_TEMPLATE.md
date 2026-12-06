# TPC-H Database Lab Report

Student ID: [fill in locally]

Name: [fill in locally]

Course: Database Principles and Applications

## 1. Environment

- DBMS: MySQL 8.4
- Client: MySQL Workbench
- Database: TPCH

## 2. Database and Tables

Include `01_schema.sql` and screenshots showing that the eight tables were created successfully. Explain the dependency order: Region, Nation, Part, Supplier, PartSupp, Customer, Orders, Lineitem.

## 3. Test Data

Include `02_seed_data.sql`, screenshots of the successful inserts, and the `SELECT * FROM PartSupp` result. Explain why parent records must exist before child records.

## 4. Integrity Constraints

Run each invalid statement in `03_required_tasks.sql` independently. Include the SQL, MySQL error screenshot, and a short explanation for:

1. Duplicate primary key
2. Invalid foreign key on insert
3. Deleting a referenced parent row
4. Invalid price and invalid available quantity

Include the cascading-delete foreign-key definition and explain its effect.

## 5. Complex Queries

Include the Task 5 aggregation query and Task 6 correlated subquery, with result screenshots and short explanations. Include the optional `NOT EXISTS` query if completed.

## 6. Low-stock Trigger

Include the log-table statement, trigger statement, two updates, and the final `StockAlert_Log` result. Explain why only a transition from at least 10 to below 10 creates a log row.

## 7. Weekly Exploration

Include one selected SQL statement and result screenshot from each of weeks 2, 3, 4, 5, 7, and 8. The selected statements are collected in `04_weekly_exploration.sql`.

## 8. Conclusion

Summarize the use of primary keys, foreign keys, check constraints, grouping, correlated subqueries, and triggers in this lab.
