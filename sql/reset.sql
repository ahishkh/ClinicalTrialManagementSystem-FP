-- =====================================================================
-- Clinical Trial Management System (CTMS)
-- File: reset.sql
-- Purpose: Drop all tables in dependency order so schema.sql can be re-run.
-- =====================================================================

-- Drop in reverse FK-dependency order
DROP TABLE adverse_event   CASCADE CONSTRAINTS;
DROP TABLE visit           CASCADE CONSTRAINTS;
DROP TABLE consent         CASCADE CONSTRAINTS;
DROP TABLE participant     CASCADE CONSTRAINTS;
DROP TABLE study_site      CASCADE CONSTRAINTS;
DROP TABLE study           CASCADE CONSTRAINTS;
DROP TABLE investigator    CASCADE CONSTRAINTS;
DROP TABLE site            CASCADE CONSTRAINTS;
DROP TABLE sponsor         CASCADE CONSTRAINTS;

-- (Optional) purge recyclebin so names are immediately reusable
PURGE RECYCLEBIN;
