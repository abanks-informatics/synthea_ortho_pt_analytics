DROP TABLE IF EXISTS observations, careplans, medications, conditions, procedures, encounters, patients CASCADE;

CREATE TABLE patients (
    id VARCHAR(64) PRIMARY KEY,
    birthdate DATE,
    deathdate DATE,
    ssn VARCHAR(20),
    drivers VARCHAR(50),
    passport VARCHAR(50),
    prefix VARCHAR(20),
    first_name VARCHAR(100),
    middle_name VARCHAR(100),
    last_name VARCHAR(100),
    suffix VARCHAR(20),
    maiden VARCHAR(100),
    marital VARCHAR(10),
    race VARCHAR(50),
    ethnicity VARCHAR(50),
    gender VARCHAR(10),
    birthplace VARCHAR(200),
    address VARCHAR(200),
    city VARCHAR(100),
    state VARCHAR(50),
    county VARCHAR(100),
    fips VARCHAR(20),
    zip VARCHAR(20),
    lat NUMERIC,
    lon NUMERIC,
    healthcare_expenses NUMERIC,
    healthcare_coverage NUMERIC,
    income NUMERIC
);

CREATE TABLE encounters (
    id VARCHAR(64) PRIMARY KEY,
    start_time TIMESTAMP,
    stop_time TIMESTAMP,
    patient VARCHAR(64) REFERENCES patients(id),
    organization VARCHAR(64),
    provider VARCHAR(64),
    payer VARCHAR(64),
    encounterclass VARCHAR(50),
    code VARCHAR(20),
    description VARCHAR(500),
    base_encounter_cost NUMERIC,
    total_claim_

-- Foreign key constraints
-- Note: careplans.id is not declared as primary key because Synthea
-- produces duplicate IDs for longitudinal care plan versioning.
-- Encounter foreign keys partially applied due to orphan references
-- in some Synthea outputs.

ALTER TABLE procedures ADD CONSTRAINT procedures_patient_fkey FOREIGN KEY (patient) REFERENCES patients(id);
ALTER TABLE conditions ADD CONSTRAINT conditions_patient_fkey FOREIGN KEY (patient) REFERENCES patients(id);
ALTER TABLE medications ADD CONSTRAINT medications_patient_fkey FOREIGN KEY (patient) REFERENCES patients(id);
ALTER TABLE careplans ADD CONSTRAINT careplans_patient_fkey FOREIGN KEY (patient) REFERENCES patients(id);
ALTER TABLE observations ADD CONSTRAINT observations_patient_fkey FOREIGN KEY (patient) REFERENCES patients(id);

ALTER TABLE observations ADD CONSTRAINT observations_encounter_fkey FOREIGN KEY (encounter) REFERENCES encounters(id);