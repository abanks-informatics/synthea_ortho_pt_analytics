--File: 05_pt_medication_patterns.sql
--Question:  What medications are most commonly prescribed to physical therapy patients? 
--Demonstrates: round, count, group by, order by, subquery
--Findings: Acetaminophen was found to be the most commonly prescribed pain medication amongst the cohort in physical therapy.
--This demonstrates a commitment to the use of non-opioid pain medication in combination with PT, rather than relying on opioid
--medications for first line intervention. A significant percentage of PT patients also demonstrated presence of chronic
--comorbidities, as statins, antihypertensives, insulin, and calcium channel blockers are highly prescribed amongst this group
--of patients.

select 
	m.description as medication_name,
	count(*) as prescription_count,
	count(distinct m.patient) as unique_patients,
	ROUND(100.0 * COUNT(DISTINCT m.patient) / (SELECT COUNT(DISTINCT patient) FROM careplans WHERE code = '773513001'), 1)
	as pct_of_pt_cohort
from 
	medications m  
where 
	m.patient IN (
    SELECT DISTINCT patient 
    FROM careplans 
    WHERE code = '773513001')
group by 
	m.description 
order by 
	prescription_count desc
limit
	20;