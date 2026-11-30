# Scratch2Build — Week 5 Database Schema Lab

## What is this?

In the Session 10 offline workshop, you will design and run a two-table relational database for FCAI E-Club activities and student registrations. The goal is to practise primary and foreign keys, constraints, SQL CRUD queries, an `INNER JOIN`, and your capstone schema design.

## Repository Structure

```text
.
├── README.md
├── .gitignore
├── .github/
│   └── pull_request_template.md
├── Code Examples/
│   ├── README.md
│   └── schema.sql
├── Block 1/
│   ├── README.md
│   ├── starter.sql
│   └── activity_schema.sql
└── Block 2/
    ├── README.md
    └── starter.sql
```

| Folder | What is inside | Do you edit it? |
| --- | --- | --- |
| [`Code Examples/`](Code%20Examples/) | Reference schema (courses and enrollments) | No, watch only |
| [`Block 1/`](Block%201/) | Build the activity registration schema | Yes, `activity_schema.sql` |
| [`Block 2/`](Block%202/) | CRUD and JOIN queries, then your capstone schema | Yes, you append to `Block 1/activity_schema.sql` |

## Session Timeline (90 minutes)

| Time | Part |
| --- | --- |
| 00:00 – 00:15 | Concept trace |
| 00:15 – 00:25 | Reference walkthrough in `Code Examples/` |
| 00:25 – 00:55 | Block 1 |
| 00:55 – 01:13 | Block 2 |
| 01:13 – 01:30 | Triage and wrap-up |

## Before You Start

You need Git, VS Code, and either the SQLite3 command-line tool or a VS Code SQLite extension.

```bash
git --version
sqlite3 --version
```

If `sqlite3` is not recognised, use the VS Code SQLite extension instead.

## How to submit your work

### 1. Fork the repository

Click the **Fork** button on GitHub to create your own copy of this repository.

### 2. Clone your fork

```bash
git clone <YOUR_FORK_URL>
cd scratch2build_session_10
code .
```

Replace `<YOUR_FORK_URL>` with the URL of your own fork.

### 3. Create your branch

Do this **before** writing any SQL.

```bash
git checkout main
git pull origin main
git checkout -b feature/yourname-db-schema
```

Replace `yourname` with your own name, using lowercase letters and hyphens if needed.

### 4. Complete the blocks

Follow the README inside [`Block 1/`](Block%201/), then the one inside [`Block 2/`](Block%202/).

### 5. Commit and push your changes

```bash
git status
git add "Block 1/activity_schema.sql"
git commit -m "feat(sql): create activities and registrations schema with seed data"
git push -u origin feature/yourname-db-schema
```

`git status` must show only your `.sql` file. Never commit `.db` or `.sqlite` files, and never commit directly to `main`.

### 6. Open a Pull Request

Open a Pull Request from your fork's `feature/yourname-db-schema` branch to the original repository's `main` branch.

Make sure the base repository is `FCAI-E-Club-Tech-Committee/scratch2build_session_10`. Use the Pull Request template and briefly explain what you changed.

### 7. Review feedback and Block 2

Ask your Pod Lead to review your Block 1 Pull Request. Push your Block 2 work as a second commit to the same branch, and the open Pull Request updates automatically.

## Definition of Done

| Deliverable | Where | Deadline |
| --- | --- | --- |
| Session 10 Lab PR | `Block 1/activity_schema.sql` in this repository | Opened during the session |
| Attendance and CSAT form (QR) | In the hall | Before leaving (strict 2-hour post-session limit) |
| Assignment #5 PR | [`scratch2build_week5_assignment`](https://github.com/FCAI-E-Club-Tech-Committee/scratch2build_week5_assignment) | Thursday, 11:59 PM EET |
| Capstone schema PR | `database/schema.sql` in `squad-[name]-capstone` | Thursday, 11:59 PM EET |

## Extra challenge (if you finish early)

Write one query that counts the registrations of each activity, using `COUNT()` and `GROUP BY`. Add it to the bottom of your script.

## Getting help

Read the exact error message first, compare your table with the reference schema, and then ask your Pod Lead. Mentors guide you with questions, but they never type on your machine.
