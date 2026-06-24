-- analysis_queries.sql
-- Some example queries for looking at data in the mini LIMS database.
-- I wrote these to practice pulling information from the tables and
-- answering some basic lab-related questions.

.mode column
.headers on


-- 1. Show all instruments and their locations
SELECT name, instrument_type, location
FROM instruments
ORDER BY location;


-- 2. Find samples that are not completed yet
SELECT external_code, study, sample_type, received_date, status
FROM samples
WHERE status <> 'Completed'
ORDER BY received_date;


-- 3. Count the number of samples for each study
SELECT study, COUNT(*) AS sample_count
FROM samples
GROUP BY study
ORDER BY sample_count DESC;


-- 4. Show completed runs with sample and assay information
SELECT
    r.run_id,
    s.external_code AS sample,
    a.assay_name AS assay,
    r.run_status
FROM runs r
JOIN samples s ON s.sample_id = r.sample_id
JOIN assays a ON a.assay_id = r.assay_id
WHERE r.run_status = 'Complete'
ORDER BY r.run_id;


-- 5. Get more details about each run
-- Joining multiple tables to get names instead of just IDs
SELECT
    r.run_id,
    s.external_code AS sample,
    a.assay_name AS assay,
    i.name AS instrument,
    o.full_name AS operator,
    r.run_status
FROM runs r
JOIN samples s ON s.sample_id = r.sample_id
JOIN assays a ON a.assay_id = r.assay_id
JOIN instruments i ON i.instrument_id = r.instrument_id
JOIN operators o ON o.operator_id = r.operator_id
ORDER BY r.run_id;


-- 6. Count how many runs each operator has done
SELECT
    o.full_name AS operator,
    o.role,
    COUNT(r.run_id) AS runs_performed
FROM operators o
LEFT JOIN runs r ON r.operator_id = o.operator_id
GROUP BY o.operator_id
ORDER BY runs_performed DESC;


-- 7. Check QC failure rate by assay
SELECT
    a.assay_name,
    COUNT(*) AS total_results,
    SUM(CASE WHEN res.qc_flag = 'Fail' THEN 1 ELSE 0 END) AS failures,
    ROUND(
        100.0 * SUM(CASE WHEN res.qc_flag = 'Fail' THEN 1 ELSE 0 END) / COUNT(*),
        1
    ) AS fail_rate_pct
FROM results res
JOIN runs r ON r.run_id = res.run_id
JOIN assays a ON a.assay_id = r.assay_id
GROUP BY a.assay_id
ORDER BY fail_rate_pct DESC;


-- 8. Calculate turnaround time for completed runs
SELECT
    s.external_code AS sample,
    a.assay_name AS assay,
    s.received_date,
    r.completed_date,
    CAST(JULIANDAY(r.completed_date) - JULIANDAY(s.received_date) AS INTEGER)
        AS turnaround_days,
    a.target_tat_days,
    CASE
        WHEN JULIANDAY(r.completed_date) - JULIANDAY(s.received_date) > a.target_tat_days
        THEN 'OVER target'
        ELSE 'within target'
    END AS tat_check
FROM runs r
JOIN samples s ON s.sample_id = r.sample_id
JOIN assays a ON a.assay_id = r.assay_id
WHERE r.completed_date IS NOT NULL
ORDER BY turnaround_days DESC;


-- 9. Check which instruments are overdue for calibration
-- DATE('now') uses the current date when this query is run
SELECT
    name,
    instrument_type,
    last_calibration,
    CAST(JULIANDAY('now') - JULIANDAY(last_calibration) AS INTEGER)
        AS days_since_calibration,
    CASE
        WHEN JULIANDAY('now') - JULIANDAY(last_calibration) > 120
        THEN 'OVERDUE'
        ELSE 'OK'
    END AS calibration_status
FROM instruments
ORDER BY days_since_calibration DESC;


-- 10. Find samples that do not have a completed run
WITH completed_samples AS (
    SELECT DISTINCT sample_id
    FROM runs
    WHERE run_status = 'Complete'
)
SELECT
    s.external_code,
    s.study,
    s.received_date,
    s.status
FROM samples s
WHERE s.sample_id NOT IN (SELECT sample_id FROM completed_samples)
ORDER BY s.received_date;
