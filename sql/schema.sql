-- schema.sql: Clinical trial attrition database (SQLite)
-- Run by notebooks/03_load_database.ipynb. Safe to rerun: it drops and recreates all tables.

PRAGMA foreign_keys = ON;

DROP TABLE IF EXISTS termination_reasons;
DROP TABLE IF EXISTS participant_flow;
DROP TABLE IF EXISTS sites;
DROP TABLE IF EXISTS trial_conditions;
DROP TABLE IF EXISTS trials;

-- One row per trial. Dates are stored as ISO text (YYYY-MM-DD) so julianday() works.
CREATE TABLE trials (
    nct_id                    TEXT PRIMARY KEY,
    title                     TEXT,
    phase_std                 TEXT NOT NULL,      -- PHASE2, PHASE3 or PHASE2_3
    status                    TEXT,
    intervention_type         TEXT,
    sponsor                   TEXT,
    sponsor_class             TEXT,
    enrollment                REAL,
    start_date                TEXT,
    primary_completion_date   TEXT,
    completion_date           TEXT,
    trial_duration_days       REAL,
    duration_imputed          INTEGER,            -- 1 if median-imputed
    enrollment_duration_days  REAL,
    n_sites                   INTEGER,
    has_results               INTEGER
);

-- One row per trial and cleaned condition.
CREATE TABLE trial_conditions (
    nct_id            TEXT NOT NULL REFERENCES trials(nct_id),
    condition_clean   TEXT NOT NULL,
    therapeutic_area  TEXT,
    PRIMARY KEY (nct_id, condition_clean)
);

-- One row per trial site.
CREATE TABLE sites (
    site_id    INTEGER PRIMARY KEY AUTOINCREMENT,
    nct_id     TEXT NOT NULL REFERENCES trials(nct_id),
    facility   TEXT,
    city       TEXT,
    country    TEXT,
    latitude   REAL,
    longitude  REAL
);

-- One row per trial with posted participant flow (results subset).
CREATE TABLE participant_flow (
    nct_id        TEXT PRIMARY KEY REFERENCES trials(nct_id),
    started       INTEGER,
    completed     INTEGER,
    dropout_rate  REAL
);

-- One row per stopped trial with a stated reason.
CREATE TABLE termination_reasons (
    nct_id           TEXT PRIMARY KEY REFERENCES trials(nct_id),
    why_stopped_raw  TEXT,
    reason_category  TEXT
);

-- Indexes on the columns used in joins and filters.
CREATE INDEX idx_trials_phase        ON trials(phase_std);
CREATE INDEX idx_trials_status       ON trials(status);
CREATE INDEX idx_conditions_nct      ON trial_conditions(nct_id);
CREATE INDEX idx_conditions_area     ON trial_conditions(therapeutic_area);
CREATE INDEX idx_sites_nct           ON sites(nct_id);
CREATE INDEX idx_sites_country       ON sites(country);
CREATE INDEX idx_flow_nct            ON participant_flow(nct_id);
CREATE INDEX idx_termination_cat     ON termination_reasons(reason_category);