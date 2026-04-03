-- =====================================================================
-- Clinical Trial Management System (CTMS)
-- File: sample_data.sql
-- Purpose: Representative INSERT statements for all 9 tables.
-- Run AFTER schema.sql.
-- =====================================================================

-- SPONSORS ------------------------------------------------------------
INSERT INTO sponsor VALUES (1, 'Novacure Therapeutics',  'Industry',   'trials@novacure.com',   'USA');
INSERT INTO sponsor VALUES (2, 'MD Anderson Cancer Ctr', 'Academic',   'research@mdanderson.org','USA');
INSERT INTO sponsor VALUES (3, 'NIH NINDS',              'Government', 'ninds@nih.gov',         'USA');
INSERT INTO sponsor VALUES (4, 'Helix Biotech',          'Industry',   'clinops@helixbio.com',  'USA');

-- SITES ---------------------------------------------------------------
INSERT INTO site VALUES (10, 'Houston Methodist Hospital',   'Houston',  'TX', 'USA', 'Houston Methodist IRB');
INSERT INTO site VALUES (11, 'MD Anderson Main Campus',      'Houston',  'TX', 'USA', 'MD Anderson IRB');
INSERT INTO site VALUES (12, 'Mass General Brigham',         'Boston',   'MA', 'USA', 'MGB IRB');
INSERT INTO site VALUES (13, 'UCSF Medical Center',          'San Francisco', 'CA', 'USA', 'UCSF IRB');

-- INVESTIGATORS -------------------------------------------------------
INSERT INTO investigator VALUES (100, 'Priya',   'Raman',    'MD, PhD', 'praman@hmh.org',       '713-555-0101', 10);
INSERT INTO investigator VALUES (101, 'Marcus',  'Chen',     'MD',      'mchen@hmh.org',        '713-555-0102', 10);
INSERT INTO investigator VALUES (102, 'Tucker',  'Netherton','PhD',     'tnetherton@mdanderson.org','713-555-0201', 11);
INSERT INTO investigator VALUES (103, 'Sarah',   'Goldberg', 'MD',      'sgoldberg@mgb.org',    '617-555-0301', 12);
INSERT INTO investigator VALUES (104, 'David',   'Park',     'MD, PhD', 'dpark@ucsf.edu',       '415-555-0401', 13);

-- STUDIES -------------------------------------------------------------
INSERT INTO study VALUES (1000, 'NVC-2024-001', 'Phase II Study of NVC-117 in Refractory Glioblastoma',
                          'II',  'Oncology',    1, DATE '2025-01-15', NULL, 'Recruiting');
INSERT INTO study VALUES (1001, 'MDA-2025-007', 'Adjuvant Immunotherapy in Stage III Melanoma',
                          'III', 'Oncology',    2, DATE '2025-03-01', NULL, 'Active');
INSERT INTO study VALUES (1002, 'NIH-EEG-2024', 'EEG Biomarkers for Early Parkinson Detection',
                          'II',  'Neurology',   3, DATE '2024-09-01', NULL, 'Active');
INSERT INTO study VALUES (1003, 'HLX-CARD-01',  'Phase I Safety Study of HLX-44 in Heart Failure',
                          'I',   'Cardiology',  4, DATE '2025-06-01', NULL, 'Recruiting');

-- STUDY_SITE (M:N) ----------------------------------------------------
INSERT INTO study_site VALUES (1000, 10, 30, DATE '2025-01-20', 100);
INSERT INTO study_site VALUES (1000, 11, 50, DATE '2025-02-01', 102);
INSERT INTO study_site VALUES (1001, 11, 80, DATE '2025-03-10', 102);
INSERT INTO study_site VALUES (1001, 12, 60, DATE '2025-03-15', 103);
INSERT INTO study_site VALUES (1002, 10, 40, DATE '2024-09-15', 101);
INSERT INTO study_site VALUES (1002, 13, 40, DATE '2024-10-01', 104);
INSERT INTO study_site VALUES (1003, 10, 20, DATE '2025-06-15', 100);

-- PARTICIPANTS --------------------------------------------------------
INSERT INTO participant VALUES (5000, 'S-1000-001', DATE '1968-04-12', 'M', DATE '2025-02-05', 1000, 10, 'Enrolled');
INSERT INTO participant VALUES (5001, 'S-1000-002', DATE '1972-11-30', 'F', DATE '2025-02-18', 1000, 10, 'Enrolled');
INSERT INTO participant VALUES (5002, 'S-1000-003', DATE '1955-07-22', 'M', DATE '2025-03-02', 1000, 11, 'Withdrawn');
INSERT INTO participant VALUES (5003, 'S-1001-001', DATE '1980-01-09', 'F', DATE '2025-04-10', 1001, 11, 'Enrolled');
INSERT INTO participant VALUES (5004, 'S-1001-002', DATE '1965-08-15', 'M', DATE '2025-04-22', 1001, 12, 'Enrolled');
INSERT INTO participant VALUES (5005, 'S-1002-001', DATE '1958-03-03', 'M', DATE '2024-10-01', 1002, 10, 'Completed');
INSERT INTO participant VALUES (5006, 'S-1002-002', DATE '1962-12-20', 'F', DATE '2024-11-12', 1002, 13, 'Enrolled');
INSERT INTO participant VALUES (5007, 'S-1003-001', DATE '1970-05-05', 'F', DATE '2025-07-01', 1003, 10, 'Screening');

-- CONSENT -------------------------------------------------------------
INSERT INTO consent VALUES (9000, 5000, 'v1.2', DATE '2025-02-04', NULL,                 100);
INSERT INTO consent VALUES (9001, 5001, 'v1.2', DATE '2025-02-17', NULL,                 100);
INSERT INTO consent VALUES (9002, 5002, 'v1.2', DATE '2025-03-01', DATE '2025-05-20',    102);
INSERT INTO consent VALUES (9003, 5003, 'v2.0', DATE '2025-04-09', NULL,                 102);
INSERT INTO consent VALUES (9004, 5004, 'v2.0', DATE '2025-04-21', NULL,                 103);
INSERT INTO consent VALUES (9005, 5005, 'v1.0', DATE '2024-09-30', NULL,                 101);
INSERT INTO consent VALUES (9006, 5006, 'v1.1', DATE '2024-11-11', NULL,                 104);
INSERT INTO consent VALUES (9007, 5007, 'v1.0', DATE '2025-06-30', NULL,                 100);

-- VISITS --------------------------------------------------------------
INSERT INTO visit VALUES (7000, 5000, 1, 'Screening',    DATE '2025-02-05', DATE '2025-02-05', 'Completed');
INSERT INTO visit VALUES (7001, 5000, 2, 'Baseline',     DATE '2025-02-12', DATE '2025-02-12', 'Completed');
INSERT INTO visit VALUES (7002, 5000, 3, 'Week 4',       DATE '2025-03-12', DATE '2025-03-13', 'Completed');
INSERT INTO visit VALUES (7003, 5000, 4, 'Week 8',       DATE '2025-04-09', NULL,              'Scheduled');
INSERT INTO visit VALUES (7004, 5001, 1, 'Screening',    DATE '2025-02-18', DATE '2025-02-18', 'Completed');
INSERT INTO visit VALUES (7005, 5001, 2, 'Baseline',     DATE '2025-02-25', NULL,              'Missed');
INSERT INTO visit VALUES (7006, 5003, 1, 'Screening',    DATE '2025-04-10', DATE '2025-04-10', 'Completed');
INSERT INTO visit VALUES (7007, 5005, 1, 'Screening',    DATE '2024-10-01', DATE '2024-10-01', 'Completed');
INSERT INTO visit VALUES (7008, 5005, 2, 'EEG Session',  DATE '2024-10-15', DATE '2024-10-15', 'Completed');
INSERT INTO visit VALUES (7009, 5005, 3, 'Follow-up',    DATE '2025-01-15', DATE '2025-01-16', 'Completed');

-- ADVERSE EVENTS ------------------------------------------------------
INSERT INTO adverse_event VALUES (8000, 5000, DATE '2025-02-20', DATE '2025-02-25', 'Mild',     'N', 'Headache, resolved with acetaminophen', 100);
INSERT INTO adverse_event VALUES (8001, 5001, DATE '2025-02-22', NULL,              'Moderate', 'N', 'Persistent nausea',                      100);
INSERT INTO adverse_event VALUES (8002, 5002, DATE '2025-05-15', DATE '2025-05-20', 'Severe',   'Y', 'Grade 3 hepatotoxicity — withdrawn',     102);
INSERT INTO adverse_event VALUES (8003, 5003, DATE '2025-05-01', DATE '2025-05-08', 'Mild',     'N', 'Injection-site erythema',                102);
INSERT INTO adverse_event VALUES (8004, 5005, DATE '2024-11-02', DATE '2024-11-04', 'Mild',     'N', 'Mild fatigue post EEG session',          101);

COMMIT;
