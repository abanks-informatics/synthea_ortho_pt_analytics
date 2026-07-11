SET client_encoding = 'UTF8';

\COPY patients(id, birthdate, deathdate, ssn, drivers, passport, prefix, first_name, middle_name, last_name, suffix, maiden, marital, race, ethnicity, gender, birthplace, address, city, state, county, fips, zip, lat, lon, healthcare_expenses, healthcare_coverage, income) FROM 'C:\Users\abank\synthea\output\csv\patients.csv' WITH (FORMAT csv, HEADER true, ENCODING 'UTF8');

\COPY encounters(id, start_time, stop_time, patient, organization, provider, payer, encounterclass, code, description, base_encounter_cost, total_claim_cost, payer_coverage, reasoncode, reasondescription) FROM 'C:\Users\abank\synthea\output\csv\encounters.csv' WITH (FORMAT csv, HEADER true, ENCODING 'UTF8');

\COPY procedures(start_time, stop_time, patient, encounter, system, code, description, base_cost, reasoncode, reasondescription) FROM 'C:\Users\abank\synthea\output\csv\procedures.csv' WITH (FORMAT csv, HEADER true, ENCODING 'UTF8');

\COPY conditions(start_date, stop_date, patient, encounter, system, code, description) FROM 'C:\Users\abank\synthea\output\csv\conditions.csv' WITH (FORMAT csv, HEADER true, ENCODING 'UTF8');

\COPY medications(start_time, stop_time, patient, payer, encounter, code, description, base_cost, payer_coverage, dispenses, totalcost, reasoncode, reasondescription) FROM 'C:\Users\abank\synthea\output\csv\medications.csv' WITH (FORMAT csv, HEADER true, ENCODING 'UTF8');

\COPY careplans(id, start_date, stop_date, patient, encounter, code, description, reasoncode, reasondescription) FROM 'C:\Users\abank\synthea\output\csv\careplans.csv' WITH (FORMAT csv, HEADER true, ENCODING 'UTF8');

\COPY observations(date_time, patient, encounter, category, code, description, value, units, type) FROM 'C:\Users\abank\synthea\output\csv\observations.csv' WITH (FORMAT csv, HEADER true, ENCODING 'UTF8');