# Block 1 – Activity Registration Schema

> **Duration:** 30 minutes (00:25 – 00:55) · **Goal:** design and run a normalized two-table schema that stores FCAI E-Club activities and student registrations.

---

## Table of Contents

- [What You Will Learn](#what-you-will-learn)
- [Files](#files)
- [Before You Start](#before-you-start)
- [Steps](#steps)
- [Expected Result](#expected-result)
- [Done Checklist](#done-checklist)
- [Common Errors](#common-errors)
- [Extra Challenge](#extra-challenge)
- [Getting Help](#getting-help)

---

## What You Will Learn

- Choosing data types for table columns
- Linking two tables with a primary key and a foreign key
- Protecting data with `NOT NULL`, `UNIQUE` and `DEFAULT`
- Inserting seed rows and checking them with `SELECT`

## Files

| File                  | Purpose                        | Do you edit it? |
| --------------------- | ------------------------------ | --------------- |
| `starter.sql`         | Reset guards and the TODO list | No              |
| `activity_schema.sql` | Your solution                  | **Yes**         |

## Before You Start

- Fork and clone the repository, then create your branch (see the main [README](../README.md#how-to-submit-your-work)).
- Confirm your branch: `git branch --show-current` should print `feature/yourname-db-schema`.

## Steps

### 1. Prepare your script

Copy everything from `starter.sql` into `activity_schema.sql`. Keep the `PRAGMA` line and both `DROP TABLE` lines at the top.

**Check:** `registrations` (the child) is dropped before `activities` (the parent).

### 2. Create the parent table: `activities` (TODO 1)

| Column       | Type      | Constraint                  |
| ------------ | --------- | --------------------------- |
| `id`         | `INTEGER` | `PRIMARY KEY AUTOINCREMENT` |
| `title`      | `TEXT`    | `NOT NULL`                  |
| `category`   | `TEXT`    | `NOT NULL`                  |
| `max_seats`  | `INTEGER` | `DEFAULT 30`                |
| `event_date` | `TEXT`    | `NOT NULL`                  |

**Check:** use these exact column names. Block 2 depends on them.

### 3. Create the child table: `registrations` (TODO 2)

| Column          | Type      | Constraint                  |
| --------------- | --------- | --------------------------- |
| `id`            | `INTEGER` | `PRIMARY KEY AUTOINCREMENT` |
| `student_name`  | `TEXT`    | `NOT NULL`                  |
| `student_email` | `TEXT`    | `UNIQUE NOT NULL`           |
| `activity_id`   | `INTEGER` | `NOT NULL`                  |
| `status`        | `TEXT`    | `DEFAULT 'confirmed'`       |

Then add a **foreign key** so that `activity_id` references `activities(id)`.

**Check:** the foreign key line goes inside the parentheses, after the last column.

### 4. Insert the seed data (TODO 3)

First insert **3 different activities**, for example REST API Workshop, SQL Schema Sprint and Startup Pitch Clinic. Write dates as `'YYYY-MM-DD'`.

Then insert **4 registrations** in this order:

| Row | `activity_id` | `status`      |
| --- | ------------- | ------------- |
| 1   | `1`           | `'confirmed'` |
| 2   | `1`           | `'waitlist'`  |
| 3   | `2`           | leave it out  |
| 4   | `3`           | leave it out  |

Every student needs a different email. Leaving `status` out proves that the default works.

**Check:** text values use single quotes, and you never type the `id` yourself.

### 5. Verify with `SELECT`

At the end of the script, select all rows from `activities`, then all rows from `registrations`.

### 6. Run your script

**SQLite command line** (works in PowerShell, Command Prompt and Bash). From the repository root:

```bash
cd "Block 1"
sqlite3 -header -column eclub_local.db ".read activity_schema.sql"
cd ..
```

**VS Code extension:** open `activity_schema.sql` and run the whole file against a local database inside `Block 1/`.

**Check:** no errors, and running it a second time gives the same result.

### 7. Commit, push and open your Pull Request

```bash
git status
git add "Block 1/activity_schema.sql"
git commit -m "feat(sql): create activities and registrations schema with seed data"
git push -u origin feature/yourname-db-schema
```

**Check:** `git status` lists `activity_schema.sql` and no `.db` file. Open a Pull Request to `main`, then ask your Pod Lead to review it.

## Expected Result

- `activities` returns **3 rows** with ids 1 to 3.
- `registrations` returns **4 rows** with ids 1 to 4.
- Row 2 shows `waitlist`. Rows 3 and 4 show `confirmed` although you did not type it.

## Done Checklist

- [ ] Both tables have a primary key
- [ ] `activity_id` has a foreign key to `activities(id)`
- [ ] 3 activities and 4 registrations are inserted
- [ ] The script runs twice with no errors
- [ ] Only `activity_schema.sql` is committed
- [ ] The Pull Request is open

## Common Errors

| Message contains                                        | Where to look                                                                    |
| ------------------------------------------------------- | -------------------------------------------------------------------------------- |
| `near ")": syntax error`                                | A comma after the last line inside `CREATE TABLE`                                |
| `no such table`                                         | The table name spelling, and whether it is created before you use it             |
| `has no column named`                                   | Column names in `INSERT` must match `CREATE TABLE`                               |
| `UNIQUE constraint failed: registrations.student_email` | Two students share an email                                                      |
| `NOT NULL constraint failed`                            | A required column is missing from your `INSERT`                                  |
| `FOREIGN KEY constraint failed`                         | `activity_id` must be an existing activity id, and activities are inserted first |
| `already exists`                                        | The `DROP TABLE IF EXISTS` lines are missing                                     |

## Extra Challenge

Add a registration with `activity_id` 99, run the script and read the error. **Delete that statement** before you commit.

## Getting Help

Read the exact error message, compare with [`Code Examples/schema.sql`](../Code%20Examples/schema.sql), and then ask your Pod Lead.

Next: [Block 2](../Block%202/).
