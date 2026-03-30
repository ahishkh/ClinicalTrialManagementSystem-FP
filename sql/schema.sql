-- =====================================================================
-- Clinical Trial Management System (CTMS)
-- File: schema.sql
-- Purpose: DDL — creates all tables, primary keys, foreign keys,
--          and check constraints for an Oracle database.
-- Author: Ahish
-- =====================================================================

-- ---------------------------------------------------------------------
-- 1. SPONSOR: pharmaceutical company / academic institution funding study
-- ---------------------------------------------------------------------
CREATE TABLE sponsor (
    sponsor_id        NUMBER(10)      PRIMARY KEY,
    sponsor_name      VARCHAR2(150)   NOT NULL UNIQUE,
    sponsor_type      VARCHAR2(20)    NOT NULL,
    contact_email     VARCHAR2(120),
    country           VARCHAR2(60)
);

-- ---------------------------------------------------------------------
-- 2. SITE: physical hospital/clinic where the trial is conducted
-- ---------------------------------------------------------------------
CREATE TABLE site (
    site_id           NUMBER(10)      PRIMARY KEY,
    site_name         VARCHAR2(150)   NOT NULL,
    city              VARCHAR2(80)    NOT NULL,
    state_province    VARCHAR2(60),
    country           VARCHAR2(60)    NOT NULL,
    irb_name          VARCHAR2(150)
);

-- ---------------------------------------------------------------------
-- 3. INVESTIGATOR: physician / PI conducting the study at a site
-- ---------------------------------------------------------------------
CREATE TABLE investigator (
    investigator_id   NUMBER(10)      PRIMARY KEY,
    first_name        VARCHAR2(60)    NOT NULL,
    last_name         VARCHAR2(60)    NOT NULL,
    credentials       VARCHAR2(40),                     -- MD, PhD, RN, etc.
    email             VARCHAR2(120)   UNIQUE,
    phone             VARCHAR2(25),
    site_id           NUMBER(10)      NOT NULL
);

-- ---------------------------------------------------------------------
-- 4. STUDY: the clinical trial / protocol
-- ---------------------------------------------------------------------
CREATE TABLE study (
    study_id          NUMBER(10)      PRIMARY KEY,
    protocol_number   VARCHAR2(40)    NOT NULL UNIQUE,
    title             VARCHAR2(300)   NOT NULL,
    phase             VARCHAR2(10)    NOT NULL,
    therapeutic_area  VARCHAR2(80),
    sponsor_id        NUMBER(10)      NOT NULL,
    start_date        DATE            NOT NULL,
    end_date          DATE,
    status            VARCHAR2(20)    DEFAULT 'Planned' NOT NULL
);

-- ---------------------------------------------------------------------
-- 5. STUDY_SITE: M:N study ⇄ site (a study runs at many sites,
--    a site runs many studies). Each pairing has an enrollment cap.
-- ---------------------------------------------------------------------
CREATE TABLE study_site (
    study_id              NUMBER(10)  NOT NULL,
    site_id               NUMBER(10)  NOT NULL,
    enrollment_target     NUMBER(6)   NOT NULL,
    activation_date       DATE,
    principal_investigator NUMBER(10) NOT NULL,
    CONSTRAINT pk_study_site  PRIMARY KEY (study_id, site_id)
);

-- ---------------------------------------------------------------------
-- 6. PARTICIPANT: trial subject (de-identified — no PHI)
-- ---------------------------------------------------------------------
CREATE TABLE participant (
    participant_id    NUMBER(10)      PRIMARY KEY,
    subject_code      VARCHAR2(20)    NOT NULL UNIQUE,   -- e.g. 'S-001-0042'
    date_of_birth     DATE            NOT NULL,
    sex               CHAR(1)         NOT NULL,
    enrollment_date   DATE            NOT NULL,
    study_id          NUMBER(10)      NOT NULL,
    site_id           NUMBER(10)      NOT NULL,
    status            VARCHAR2(20)    DEFAULT 'Enrolled' NOT NULL,
        REFERENCES study_site(study_id, site_id)
);

-- ---------------------------------------------------------------------
-- 7. CONSENT: signed informed-consent records (versioned)
-- ---------------------------------------------------------------------
CREATE TABLE consent (
    consent_id        NUMBER(10)      PRIMARY KEY,
    participant_id    NUMBER(10)      NOT NULL,
    consent_version   VARCHAR2(20)    NOT NULL,
    consent_date      DATE            NOT NULL,
    withdrawn_date    DATE,
    obtained_by       NUMBER(10)      NOT NULL
);

-- ---------------------------------------------------------------------
-- 8. VISIT: scheduled / completed protocol visits per participant
-- ---------------------------------------------------------------------
CREATE TABLE visit (
    visit_id          NUMBER(10)      PRIMARY KEY,
    participant_id    NUMBER(10)      NOT NULL,
    visit_number      NUMBER(3)       NOT NULL,
    visit_type        VARCHAR2(30)    NOT NULL,
    scheduled_date    DATE            NOT NULL,
    actual_date       DATE,
    visit_status      VARCHAR2(20)    DEFAULT 'Scheduled' NOT NULL,
    CONSTRAINT uq_visit        UNIQUE (participant_id, visit_number)
);

-- ---------------------------------------------------------------------
-- 9. ADVERSE_EVENT: AE reports tied to a participant
-- ---------------------------------------------------------------------
CREATE TABLE adverse_event (
    ae_id             NUMBER(10)      PRIMARY KEY,
    participant_id    NUMBER(10)      NOT NULL,
    onset_date        DATE            NOT NULL,
    resolved_date     DATE,
    severity          VARCHAR2(15)    NOT NULL,
    serious_flag      CHAR(1)         DEFAULT 'N' NOT NULL,
    description       VARCHAR2(500),
    reported_by       NUMBER(10)      NOT NULL
);
