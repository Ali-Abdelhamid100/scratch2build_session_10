-- ============================================================================
-- SCRATCH2BUILD — WEEK 5 OFFLINE LAB (SESSION 10)
-- File: Block 1/starter.sql
-- Instructions: Copy everything from this file into Block 1/activity_schema.sql
-- ============================================================================

PRAGMA foreign_keys = ON;

DROP TABLE IF EXISTS registrations;
DROP TABLE IF EXISTS activities;

-- TODO 1: Create the parent table `activities`
-- Columns:
--   id          INTEGER PRIMARY KEY AUTOINCREMENT
--   title       TEXT NOT NULL
--   category    TEXT NOT NULL
--   max_seats   INTEGER DEFAULT 30
--   event_date  TEXT NOT NULL
CREATE TABLE activities (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    title TEXT NOT NULL,
    category TEXT NOT NULL,
    max_seats INTEGER DEFAULT 30,
    event_date TEXT NOT NULL
);


-- TODO 2: Create the child table `registrations`
-- Columns:
--   id             INTEGER PRIMARY KEY AUTOINCREMENT
--   student_name   TEXT NOT NULL
--   student_email  TEXT UNIQUE NOT NULL
--   activity_id    INTEGER NOT NULL
--   status         TEXT DEFAULT 'confirmed'
-- Constraint:
--   FOREIGN KEY (activity_id) REFERENCES activities(id)
CREATE TABLE registrations (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    student_name TEXT NOT NULL,
    student_email TEXT UNIQUE NOT NULL,
    activity_id INTEGER NOT NULL,
    status TEXT DEFAULT 'confirmed',
    FOREIGN KEY (activity_id) REFERENCES activities(id)
);


-- TODO 3: Insert seed data
--   1. Insert 3 different activities (dates formatted as 'YYYY-MM-DD')
--   2. Insert 4 registrations in this exact order:
--      - Row 1: activity_id = 1, status = 'confirmed'
--      - Row 2: activity_id = 1, status = 'waitlist'
--      - Row 3: activity_id = 2, leave status out (tests DEFAULT 'confirmed')
--      - Row 4: activity_id = 3, leave status out (tests DEFAULT 'confirmed')
INSERT INTO activities (title, category, max_seats, event_date)
VALUES
    ('SQL Basics', 'Database', 25, '2024-07-15'),
    ('Advanced SQL', 'Database', 20, '2024-08-01'),
    ('Data Analysis with SQL', 'Analytics', 30, '2024-09-10');

INSERT INTO registrations (student_name, student_email, activity_id, status)
VALUES
    ('Alice Johnson', 'alice.johnson@example.com', 1, 'confirmed'),
    ('Bob Smith', 'bob.smith@example.com', 1, 'waitlist'),
    ('Charlie Brown', 'charlie.brown@example.com', 2, 'confirmed'),
    ('Diana Prince', 'diana.prince@example.com', 3, 'confirmed');


-- TODO 4: Verify with SELECT
--   Select all rows from `activities`, then all rows from `registrations`
SELECT * FROM activities;
SELECT * FROM registrations;