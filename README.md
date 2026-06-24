# Lab Sample Tracking Mini LIMS (SQL)

A small SQL project that simulates a simple laboratory sample tracking system.

The idea was to build a database that follows samples through a basic lab workflow:
samples come in, tests are performed, operators and instruments are recorded, and results are stored with QC information.

Built using **SQLite** and plain SQL. This project focuses on practicing database basics like creating tables, connecting data with relationships, and writing queries to answer useful lab questions.

---

## Why I built this

A lot of lab work depends on keeping track of data:

- Which sample was tested?
- Which assay was run?
- Who performed the run?
- Did the result pass QC?
- Are any samples waiting to be completed?

This project is a small version of that kind of system and shows how SQL can be used to organize and analyze operational data.

---

## Database structure

The database contains six main tables:

| Table | Description |
|---|---|
| `operators` | People performing lab runs |
| `instruments` | Lab machines and calibration information |
| `assays` | Available tests and their expected turnaround times |
| `samples` | Samples received by the lab and their current status |
| `runs` | Connects a sample, assay, instrument, and operator together |
| `results` | Measurements from each run and QC pass/fail status |

Relationship overview:

```
samples
   |
   |
 runs ---- instruments
   |
   |
results

runs also connects to:
assays
operators
```

The `runs` table is the main connection point because one run needs information from the sample, test, machine, and operator involved.

---

## SQL queries included

The `analysis_queries.sql` file contains queries that explore the database:

1. Show all instruments and locations
2. Find samples that are still pending
3. Count samples by study
4. Show completed runs with sample and assay information
5. Display full run details using multiple joins
6. Count runs completed by each operator
7. Calculate QC failure rates by assay
8. Compare turnaround time against targets
9. Find instruments that need calibration
10. Find samples that do not have a completed run yet

The queries start simple and get a bit more advanced while using things like `JOIN`, `GROUP BY`, `CASE`, and CTEs.

---

## How to run

You need `sqlite3` installed.

Create the database:

```bash
sqlite3 lab.db < schema.sql
sqlite3 lab.db < seed_data.sql
```

Run the analysis queries:

```bash
sqlite3 lab.db < analysis_queries.sql
```

You can also open the database and test your own queries:

```bash
sqlite3 lab.db
```

Inside sqlite:

```sql
.mode column
.headers on

SELECT study, COUNT(*) AS sample_count
FROM samples
GROUP BY study;
```

Exit with:

```sql
.quit
```

---

## Project files

| File | Purpose |
|---|---|
| `schema.sql` | Creates the database tables and relationships |
| `seed_data.sql` | Adds sample lab data |
| `analysis_queries.sql` | Contains example analysis queries |

The database file (`lab.db`) is not included because it can be recreated anytime using the SQL files above.

---

## Tech used

- SQLite
- SQL
- Tables and relationships
- `CREATE TABLE`
- `INSERT`
- `SELECT`
- `JOIN`
- `GROUP BY`
- `CASE`
- Date calculations
- CTEs
