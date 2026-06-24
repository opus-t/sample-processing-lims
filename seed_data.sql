-- seed_data.sql
-- Adds some example data for testing the database.
-- Run after schema.sql.

PRAGMA foreign_keys = ON;

-- Operators
INSERT INTO operators (operator_id, full_name, role, certified) VALUES
(1, 'Amelia Chen',     'Lead Analyst', 1),
(2, 'Marcus Obi',      'Analyst',      1),
(3, 'Sofia Russo',     'Analyst',      1),
(4, 'Daniel Park',     'Technician',   0),
(5, 'Leila Haddad',    'Analyst',      1),
(6, 'Tomas Becker',    'Technician',   0),
(7, 'Priya Nair',      'Lead Analyst', 1),
(8, 'Owen Wright',     'Analyst',      0);

-- Instruments
-- Some dates are older on purpose to test calibration queries.
INSERT INTO instruments (instrument_id, name, instrument_type, location, last_calibration) VALUES
(1, 'MultiFlo FX-01',   'Plate Washer/Dispenser', 'Lab A', '2026-04-10'),
(2, 'Synergy HTX-02',   'Plate Reader',           'Lab A', '2026-05-22'),
(3, 'CytoFLEX-03',      'Flow Cytometer',         'Lab B', '2025-11-30'),
(4, 'Synergy HTX-04',   'Plate Reader',           'Lab B', '2026-01-15'),
(5, 'MultiFlo FX-05',   'Plate Washer/Dispenser', 'Lab C', '2026-03-05'),
(6, 'CytoFLEX-06',      'Flow Cytometer',         'Lab C', '2025-12-12');

-- Assays
INSERT INTO assays (assay_id, assay_name, method, target_tat_days) VALUES
(1, 'IL-6 Cytokine Panel',     'Immunoassay',     3),
(2, 'TNF-alpha ELISA',         'Immunoassay',     3),
(3, 'T-Cell Phenotyping',      'Flow Cytometry',  5),
(4, 'B-Cell Phenotyping',      'Flow Cytometry',  5),
(5, 'CRP Quantification',      'Immunoassay',     2),
(6, 'Multiplex Inflammation',  'Immunoassay',     4);

-- Samples
INSERT INTO samples (sample_id, external_code, study, sample_type, received_date, status) VALUES
(1,  'SMP-1001', 'INFLAME-2026', 'Serum',       '2026-05-04', 'Completed'),
(2,  'SMP-1002', 'INFLAME-2026', 'Serum',       '2026-05-04', 'Completed'),
(3,  'SMP-1003', 'INFLAME-2026', 'Plasma',      '2026-05-05', 'Completed'),
(4,  'SMP-1004', 'ONCO-PROFILE',  'Whole Blood', '2026-05-06', 'Completed'),
(5,  'SMP-1005', 'ONCO-PROFILE',  'Whole Blood', '2026-05-06', 'Completed'),
(6,  'SMP-1006', 'INFLAME-2026', 'Serum',       '2026-05-08', 'Completed'),
(7,  'SMP-1007', 'INFLAME-2026', 'Plasma',      '2026-05-08', 'In Progress'),
(8,  'SMP-1008', 'ONCO-PROFILE',  'Whole Blood', '2026-05-09', 'Completed'),
(9,  'SMP-1009', 'IMMUNO-LONG',   'Serum',       '2026-05-11', 'Completed'),
(10, 'SMP-1010', 'IMMUNO-LONG',   'Serum',       '2026-05-11', 'In Progress'),
(11, 'SMP-1011', 'ONCO-PROFILE',  'Whole Blood', '2026-05-12', 'Completed'),
(12, 'SMP-1012', 'INFLAME-2026', 'Plasma',      '2026-05-13', 'Completed'),
(13, 'SMP-1013', 'IMMUNO-LONG',   'Serum',       '2026-05-14', 'Completed'),
(14, 'SMP-1014', 'ONCO-PROFILE',  'Whole Blood', '2026-05-15', 'In Progress'),
(15, 'SMP-1015', 'INFLAME-2026', 'Serum',       '2026-05-15', 'Completed'),
(16, 'SMP-1016', 'IMMUNO-LONG',   'Plasma',      '2026-05-18', 'Completed'),
(17, 'SMP-1017', 'ONCO-PROFILE',  'Whole Blood', '2026-05-18', 'Completed'),
(18, 'SMP-1018', 'INFLAME-2026', 'Serum',       '2026-05-19', 'Received'),
(19, 'SMP-1019', 'IMMUNO-LONG',   'Serum',       '2026-05-20', 'Received'),
(20, 'SMP-1020', 'ONCO-PROFILE',  'Whole Blood', '2026-05-20', 'Completed'),
(21, 'SMP-1021', 'INFLAME-2026', 'Plasma',      '2026-05-21', 'Completed'),
(22, 'SMP-1022', 'IMMUNO-LONG',   'Serum',       '2026-05-22', 'In Progress'),
(23, 'SMP-1023', 'ONCO-PROFILE',  'Whole Blood', '2026-05-22', 'Received'),
(24, 'SMP-1024', 'INFLAME-2026', 'Serum',       '2026-05-25', 'Received');

-- Runs
-- run_status: Complete = finished, Pending = started not finished, Failed = run failed
INSERT INTO runs (run_id, sample_id, assay_id, instrument_id, operator_id, run_date, completed_date, run_status) VALUES
(1,  1,  1, 2, 1, '2026-05-05', '2026-05-06', 'Complete'),
(2,  1,  5, 2, 2, '2026-05-05', '2026-05-06', 'Complete'),
(3,  2,  1, 4, 3, '2026-05-05', '2026-05-07', 'Complete'),
(4,  3,  2, 2, 2, '2026-05-06', '2026-05-08', 'Complete'),
(5,  4,  3, 3, 5, '2026-05-07', '2026-05-11', 'Complete'),
(6,  5,  3, 6, 5, '2026-05-07', '2026-05-13', 'Complete'),
(7,  6,  1, 2, 1, '2026-05-09', '2026-05-10', 'Complete'),
(8,  6,  6, 4, 3, '2026-05-09', '2026-05-12', 'Complete'),
(9,  7,  2, 4, 8, '2026-05-09', NULL,         'Pending'),
(10, 8,  4, 3, 5, '2026-05-10', '2026-05-14', 'Complete'),
(11, 9,  5, 2, 2, '2026-05-12', '2026-05-13', 'Complete'),
(12, 9,  1, 2, 1, '2026-05-12', '2026-05-13', 'Complete'),
(13, 10, 6, 4, 8, '2026-05-12', NULL,         'Pending'),
(14, 11, 3, 3, 5, '2026-05-13', '2026-05-18', 'Complete'),
(15, 12, 2, 2, 3, '2026-05-14', '2026-05-16', 'Complete'),
(16, 12, 1, 4, 1, '2026-05-14', '2026-05-15', 'Complete'),
(17, 13, 5, 2, 2, '2026-05-15', '2026-05-16', 'Complete'),
(18, 14, 4, 6, 5, '2026-05-16', NULL,         'Pending'),
(19, 15, 1, 4, 3, '2026-05-16', '2026-05-18', 'Complete'),
(20, 15, 6, 2, 1, '2026-05-16', '2026-05-21', 'Complete'),
(21, 16, 2, 4, 8, '2026-05-19', '2026-05-22', 'Complete'),
(22, 17, 3, 3, 5, '2026-05-19', '2026-05-23', 'Complete'),
(23, 4,  1, 2, 4, '2026-05-07', '2026-05-08', 'Failed'),
(24, 20, 4, 6, 7, '2026-05-21', '2026-05-25', 'Complete'),
(25, 21, 1, 2, 1, '2026-05-22', '2026-05-23', 'Complete'),
(26, 21, 5, 4, 2, '2026-05-22', '2026-05-23', 'Complete'),
(27, 22, 6, 4, 8, '2026-05-23', NULL,         'Pending'),
(28, 16, 1, 2, 3, '2026-05-19', '2026-05-20', 'Complete'),
(29, 11, 5, 4, 6, '2026-05-13', '2026-05-15', 'Complete'),
(30, 8,  3, 6, 5, '2026-05-10', '2026-05-16', 'Complete');

-- Results
-- qc_flag: 'Pass' = within acceptance criteria, 'Fail' = out of spec
INSERT INTO results (result_id, run_id, analyte, value, unit, qc_flag) VALUES
(1,  1,  'IL-6',        4.2,   'pg/mL', 'Pass'),
(2,  2,  'CRP',         3.1,   'mg/L',  'Pass'),
(3,  3,  'IL-6',        8.9,   'pg/mL', 'Pass'),
(4,  4,  'TNF-alpha',   12.4,  'pg/mL', 'Pass'),
(5,  5,  'CD3+ T-cell', 68.0,  '%',     'Pass'),
(6,  5,  'CD4+ T-cell', 41.2,  '%',     'Pass'),
(7,  6,  'CD3+ T-cell', 71.5,  '%',     'Fail'),
(8,  6,  'CD4+ T-cell', 39.8,  '%',     'Pass'),
(9,  7,  'IL-6',        5.0,   'pg/mL', 'Pass'),
(10, 8,  'IL-1beta',    2.3,   'pg/mL', 'Pass'),
(11, 8,  'IL-8',        15.7,  'pg/mL', 'Pass'),
(12, 10, 'CD19+ B-cell',11.0,  '%',     'Pass'),
(13, 11, 'CRP',         6.8,   'mg/L',  'Pass'),
(14, 12, 'IL-6',        3.7,   'pg/mL', 'Pass'),
(15, 14, 'CD3+ T-cell', 65.4,  '%',     'Pass'),
(16, 14, 'CD8+ T-cell', 24.1,  '%',     'Pass'),
(17, 15, 'TNF-alpha',   9.9,   'pg/mL', 'Fail'),
(18, 16, 'IL-6',        4.5,   'pg/mL', 'Pass'),
(19, 17, 'CRP',         2.2,   'mg/L',  'Pass'),
(20, 19, 'IL-6',        7.1,   'pg/mL', 'Pass'),
(21, 20, 'IL-1beta',    3.0,   'pg/mL', 'Pass'),
(22, 20, 'IL-8',        18.2,  'pg/mL', 'Fail'),
(23, 21, 'TNF-alpha',   10.6,  'pg/mL', 'Pass'),
(24, 22, 'CD3+ T-cell', 70.2,  '%',     'Pass'),
(25, 22, 'CD8+ T-cell', 22.8,  '%',     'Pass'),
(26, 24, 'CD19+ B-cell',9.4,   '%',     'Pass'),
(27, 25, 'IL-6',        5.8,   'pg/mL', 'Pass'),
(28, 26, 'CRP',         4.0,   'mg/L',  'Pass'),
(29, 28, 'IL-6',        6.3,   'pg/mL', 'Pass'),
(30, 29, 'CRP',         5.5,   'mg/L',  'Fail'),
(31, 30, 'CD4+ T-cell', 38.0,  '%',     'Pass'),
(32, 10, 'CD20+ B-cell',10.2,  '%',     'Pass'),
(33, 24, 'CD20+ B-cell',8.9,   '%',     'Pass');
