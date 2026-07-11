# Physical Therapy Analytics on EHR Data

Used Synthea to generate 5,000 synthetic patient records to be analyzed using PostgreSQL. Analytics focused on orthopedic care pathways and the utilization of physical therapy after orthopedic injury. 

## About This Project

This project aims to analyze a Synthea generated electronic health record dataset. Specifically, this project establishes a cohort of patients with musculoskeletal injuries that have been seen for episodes of physical therapy. Specific analyses included in this project include cohort demographics, PT episode duration based on diagnosis, PT utilization by those from different age ranges, identification of high-utilizers, and prescribing patterns for pain management.

This dataset simulates a realistic orthopedic patient population, despite its synthetic nature. This is evident by trends in the data, including shorter duration of PT care for minor sprains and longer durations of PT care for ligament/tendon injuries. This matches my real world clinical experience treating patients with a multitude of orthopedic conditions. 

This project is authored by a practicing Physical Therapist Assistant using their clinical domain expertise to design realistic analytics questions on Synthea data.

## Dataset

- **Source**: [Synthea](https://github.com/synthetichealth/synthea) v3.x, 
  configured for age range 50–85
- **Size**: 5,000 patients generated → 7,021 loaded (includes deceased); 
  ~692K encounters, ~1.97M procedures, ~1.62M conditions, ~1.56M medications, 
  ~10.8M observations
- **Coding standards**: SNOMED CT for diagnoses and procedures, RxNorm for 
  medications, LOINC for observations
- **Generation command**: 
  `run_synthea.bat -p 5000 -a 50-85 --exporter.csv.export true`

## Tech Stack

- **Database**: PostgreSQL 18
- **Client**: DBeaver
- **Data generation**: Synthea (Java)
- **Environment**: Windows 11

## Repository Structure

```
├── README.md               Project overview (this file)
├── schema/
│   ├── schema.sql          DDL for all tables + foreign keys + indexes
│   └── load_data.sql       \COPY commands to load Synthea CSV output
└── queries/
    ├── 01_pt_cohort_summary.sql          Demographics of the PT cohort
    ├── 02_pt_episodes_by_diagnosis.sql   Episode duration by diagnosis
    ├── 03_age_band_analysis.sql          Utilization by clinical age band
    ├── 04_high_utilizers.sql             Patients with 3+ PT episodes
    └── 05_pt_medication_patterns.sql     Medication co-prescribing patterns
```

## Key Findings

- **Total PT cohort of 1,066 unique patients**: Nearly even gender split; 50.9% of these patients were male, and 49.1% were female. Mean male age was 61.3 years, while mean female age was 63.5 years. 

- **Two distinct rehabilitation profiles were seen**: Minor soft tissue injuries (sprains) and major tendon/ligament injuries. Significantly longer durations of recovery were noted with these major injuries, with   ~3x the duration length compared to minor soft tissue injuries. 

- **The vast majority, 95%+, of the PT cohort is age 40+**: This reflects the age generation parameters used in Synthea to generate the data. Number of PT episodes remained consistent amongst different age bands. 

- **50+ patients were determined to be high PT utilizers**: High utilizers defined as those who had 3+ PT episodes over multiple years. These high utilizers were seen to be predominantly female and age 62 and over. 

- **Significant chronic disease burden within PT cohort**: 26.6% on statins, 25.5% on antihypertensives, 15.3% on insulin. Acetaminophen was widely prescribed (61.6% of the PT cohort), consistent with first-line non-opioid analgesia guidance. However, opioid combination products were prescribed to more PT patients than plain ibuprofen — a pattern that would warrant review against current opioid prescribing guidelines in a real-world dataset.

## How to Reproduce

1. Install PostgreSQL 15+ and DBeaver (or your SQL client of choice).
2. Install Java 17+ and clone Synthea from 
   https://github.com/synthetichealth/synthea.
3. Generate the dataset:  
   `run_synthea.bat -p 5000 -a 50-85 --exporter.csv.export true 
    --exporter.fhir.export false`
4. Create a database (`CREATE DATABASE synthea_ortho;`) and run 
   `schema/schema.sql` to create tables and constraints.
5. Update the file paths in `schema/load_data.sql` to match your Synthea 
   output location, then run it in psql or DBeaver.
6. Run any query in `queries/` to reproduce the analyses

## Data Quality Notes

Analytical decisions made after inspecting the underlying data:

- **PT episodes start on the same date as the associated diagnosis** in  Synthea's care plan modules. Time-to-treatment analyses are therefore not meaningful in this dataset; production analyses of referral delay would require de-identified claims or real EHR data.
- **Some care plan stop dates extend into future dates** as Synthea does not anchor its simulation to the current calendar date. Operational queries would filter on `stop_date <= CURRENT_DATE`.

## Future Work

- Add a cost based analysis using encounter and medication cost fields. 
- Extend cohort to include occupational therapy care plans.
- Run on a larger cohort of patients to capture more joint replacement patients.

## Author

**Andrew Banks** — health informatics project portfolio  
Built July 2026


