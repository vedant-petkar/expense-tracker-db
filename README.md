# Expense Tracker Database

A small SQLite database for tracking personal expenses, with sample data and reporting queries.

## What it shows
- Two linked tables (`categories` and `expenses`) using a foreign key
- Data validation with `NOT NULL`, `UNIQUE`, and `CHECK (amount > 0)`
- Reports using `JOIN`, `SUM`, `GROUP BY`, `ORDER BY`, and `LIMIT`

## Files
- `schema.sql`: creates the tables and inserts sample data
- `queries.sql`: reports (all expenses, totals per category, totals per month, top 3)

## How to run
```bash
sqlite3 expenses.db < schema.sql
sqlite3 -header -column expenses.db < queries.sql
```