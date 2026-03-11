# Coursework 2 – Normalization & SQL Queries (MySQL)

This repository contains my submission for **Coursework 2: Normalization (up to 3NF) and SQL queries** using MySQL.

## What’s included

- **`normalization_process.md`**: raw (denormalized) dataset description and the normalization process up to **3NF** (candidate key, dependencies, and final relations).
- **`schema.sql`**: `CREATE TABLE` statements with primary/foreign keys and constraints.
- **`data.sql`**: `INSERT` statements to populate the tables (30 total records across all tables).
- **`queries.sql`**: required SQL queries for aggregation/filtering/grouping/reporting, plus example `SELECT` queries for each table.

## How to import into MySQL

1. Create a database (example):

```sql
CREATE DATABASE coursework2;
USE coursework2;
```

2. Run the schema, then the data:

```sql
SOURCE schema.sql;
SOURCE data.sql;
```

3. Run the required queries:

```sql
SOURCE queries.sql;
```

## Database export (phpMyAdmin / CLI)

The final MySQL database can be exported (structure + data) and saved in the repository root as:

- **`exported_database.sql`**

## Notes

- The schema is based on a 3NF decomposition into `employees` and `departments`.
- The raw dataset shown in `normalization_process.md` is the original “flat” table used as the starting point.

