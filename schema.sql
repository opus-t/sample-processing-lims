-- schema.sql
-- Creates the tables for the mini LIMS database.
-- SQLite database.
--
-- This is just the database setup. Run this before adding data.

-- Turn on foreign keys in SQLite so table relationships work.
PRAGMA foreign_keys = ON;

-- Remove old tables first so this file can be run again without errors.
DROP TABLE IF EXISTS results;
DROP TABLE IF EXISTS runs;
DROP TABLE IF EXISTS samples;
DROP TABLE IF EXISTS assays;
DROP TABLE IF EXISTS instruments;
DROP TABLE IF EXISTS operators;

-- Operators table (people running the tests)
CREATE TABLE operators (
    operator_id  INTEGER PRIMARY KEY,   -- unique ID for each person
    full_name    TEXT    NOT NULL,
    role         TEXT    NOT NULL,      -- e.g. 'Analyst', 'Lead', 'Technician'
    certified    INTEGER NOT NULL DEFAULT 0   -- 0 = not certified, 1 = certified
);

-- Instruments used for running assays
CREATE TABLE instruments (
    instrument_id     INTEGER PRIMARY KEY,
    name              TEXT NOT NULL,
    instrument_type   TEXT NOT NULL,        -- e.g. 'Plate Reader', 'Flow Cytometer'
    location          TEXT,
    last_calibration  TEXT                  -- date as text 'YYYY-MM-DD'
);

-- List of available assays
CREATE TABLE assays (
    assay_id         INTEGER PRIMARY KEY,
    assay_name       TEXT NOT NULL,
    method           TEXT NOT NULL,         -- e.g. 'Immunoassay', 'Flow Cytometry'
    target_tat_days  INTEGER NOT NULL       -- target turnaround time, in days
);

-- samples: the biological samples received by the lab
CREATE TABLE samples (
    sample_id      INTEGER PRIMARY KEY,
    external_code  TEXT NOT NULL UNIQUE,    -- the barcode/label on the tube
    study          TEXT,                    -- which project/study it belongs to
    sample_type    TEXT,                    -- e.g. 'Serum', 'Plasma', 'Whole Blood'
    received_date  TEXT NOT NULL,           -- date as text 'YYYY-MM-DD'
    status         TEXT NOT NULL DEFAULT 'Received'  -- Received / In Progress / Completed
);

-- runs: one execution of one assay on one sample
-- This is the "link" table that ties everything together.
CREATE TABLE runs (
    run_id          INTEGER PRIMARY KEY,
    sample_id       INTEGER NOT NULL,
    assay_id        INTEGER NOT NULL,
    instrument_id   INTEGER NOT NULL,
    operator_id     INTEGER NOT NULL,
    run_date        TEXT NOT NULL,          -- when the run started
    completed_date  TEXT,                   -- when results were finalized (NULL if not done)
    run_status      TEXT NOT NULL DEFAULT 'Pending',  -- Pending / Complete / Failed

    -- Foreign keys: each value below must match an existing row
    -- in the referenced table. This keeps the data consistent.
    FOREIGN KEY (sample_id)     REFERENCES samples(sample_id),
    FOREIGN KEY (assay_id)      REFERENCES assays(assay_id),
    FOREIGN KEY (instrument_id) REFERENCES instruments(instrument_id),
    FOREIGN KEY (operator_id)   REFERENCES operators(operator_id)
);

-- results: the individual measurements produced by a run
-- A single run can produce several measured analytes.
CREATE TABLE results (
    result_id  INTEGER PRIMARY KEY,
    run_id     INTEGER NOT NULL,
    analyte    TEXT NOT NULL,               -- what was measured, e.g. 'IL-6'
    value      REAL,                        -- the numeric result
    unit       TEXT,                        -- e.g. 'pg/mL'
    qc_flag    TEXT NOT NULL DEFAULT 'Pass',-- Pass / Fail (quality control)
    FOREIGN KEY (run_id) REFERENCES runs(run_id)
);
