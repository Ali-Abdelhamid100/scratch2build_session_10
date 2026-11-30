# Block 2 – CRUD Challenge and Capstone Schema Sync

> **Duration:** 18 minutes (00:55 – 01:13) · **Goal:** query and safely change your data (Track A), then design your squad's database schema (Track B).

Start only after your **Block 1 Pull Request is open and reviewed by your Pod Lead**.

---

## Table of Contents

- [Block 2 – CRUD Challenge and Capstone Schema Sync](#block-2--crud-challenge-and-capstone-schema-sync)
  - [Table of Contents](#table-of-contents)
  - [What You Will Learn](#what-you-will-learn)
  - [Files](#files)
  - [Before You Start](#before-you-start)
  - [Track A – CRUD and JOIN Queries](#track-a--crud-and-join-queries)
    - [1. Filtered query](#1-filtered-query)
    - [2. Safe update](#2-safe-update)
    - [3. Safe delete](#3-safe-delete)
    - [4. Inner join](#4-inner-join)
    - [Run and push](#run-and-push)
  - [Track B – Capstone Squad Schema](#track-b--capstone-squad-schema)
  - [Done Checklist](#done-checklist)
  - [Common Errors](#common-errors)
  - [Extra Challenge](#extra-challenge)
  - [Getting Help](#getting-help)

---

## What You Will Learn

- Filtering rows with `SELECT ... WHERE`
- Changing and deleting a single row safely by its primary key
- Combining two tables with `INNER JOIN`
- Turning project ideas into related database tables

## Files

| File                             | Purpose                            | Do you edit it? |
| -------------------------------- | ---------------------------------- | --------------- |
| `starter.sql`                    | The four query TODOs               | No              |
| `../Block 1/activity_schema.sql` | Add your queries to the **bottom** | **Yes**         |

## Before You Start

- Stay on the same branch: `feature/yourname-db-schema`.
- Copy everything from `starter.sql` to the bottom of `Block 1/activity_schema.sql`.

## Track A – CRUD and JOIN Queries

### 1. Filtered query

Return `id`, `student_name` and `student_email` for registrations where `activity_id` is 1 **and** `status` is `'confirmed'`.

**Check:** exactly **1 row** (registration 1).

### 2. Safe update

Change registration **2** from `'waitlist'` to `'confirmed'`. Target it by its primary key.

**Check:** only row 2 changes.

### 3. Safe delete

Delete registration **4** by its primary key.

> **Never run `UPDATE` or `DELETE` without `WHERE`.** Without it, every row is affected. Tip: run a `SELECT` with the same `WHERE` first to see what will be touched.

**Check:** 3 registrations remain.

### 4. Inner join

Show each registration's `student_name` and `status` together with the activity `title`, sorted alphabetically by `student_name`.

**Check:** **3 rows**, all `confirmed`, with activity titles instead of id numbers.

### Run and push

From the repository root:

```bash
cd "Block 1"
sqlite3 -header -column eclub_local.db ".read activity_schema.sql"
cd ..

git add "Block 1/activity_schema.sql"
git commit -m "feat(sql): add CRUD and JOIN queries"
git push
```

Your open Pull Request now includes the second commit.

## Track B – Capstone Squad Schema

Work with your squad around your **Backend & Data Lead**, inside your `squad-[name]-capstone` repository (not this one).

1. Create a feature branch:

   ```bash
   git checkout main
   git pull origin main
   git checkout -b feature/database-schema
   ```

2. Open your approved `PROPOSAL.md` and list the main things your MVP stores.
3. Create `database/schema.sql` with **2 to 3 core tables**.
4. Add explicit `PRIMARY KEY`, `FOREIGN KEY`, `NOT NULL` and `UNIQUE` constraints.
5. Add realistic `INSERT INTO` seed rows, so every member can test queries locally.
6. Add at least **3 core `SELECT` queries** (required by Assignment #5).
7. Ask your Pod Lead to check the relationships between your tables.
8. Push, and open the squad Pull Request:

   ```bash
   git add database/schema.sql
   git commit -m "feat(db): add capstone database schema"
   git push -u origin feature/database-schema
   ```

**Due Thursday, 11:59 PM.** Each member leaves at least 1 inline review comment.

## Done Checklist

- [ ] All 4 queries are at the bottom of `activity_schema.sql`
- [ ] The script runs from top to bottom with no errors
- [ ] `UPDATE` and `DELETE` both have a `WHERE`
- [ ] The second commit appears in your Pull Request
- [ ] Your squad's tables are agreed and checked by your Pod Lead

## Common Errors

| Symptom                               | Where to look                                                        |
| ------------------------------------- | -------------------------------------------------------------------- |
| The filtered query returns nothing    | Registration 1 needs `activity_id` 1 and status `'confirmed'`        |
| `ambiguous column name`               | Both tables have an `id`, so write the table name or alias before it |
| The join returns too many rows        | The `ON` condition that links the two tables                         |
| Every row changed or disappeared      | A missing `WHERE`. Fix the query and run the whole script again      |
| Row ids look different from this page | Run the whole script from the top, so the tables are rebuilt         |

## Extra Challenge

Change your join so it shows only the registrations of one activity category.

## Getting Help

Read the error message, test one query at a time, and then ask your Pod Lead.

Back to the main [README](../README.md#definition-of-done).
