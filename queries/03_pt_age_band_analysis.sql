--File: 03_pt_age_band_analysis.sql
--Question: How many unique patients have been seen for physical therapy in different age ranges? How many
--episodes of care are there total for these patients and how many episodes is typical for each patient?
--Demonstrates: CASE WHEN, count, round, inner join, group by, order by 
--Findings: It was found that the majority of the patients within this cohort were either middle aged
--or older adults. It was consistently found amongst all age ranges that each patient was seen for ~2.1
--episodes of care. This was slightly higher for pediatric patients, possibly suggesting higher chance
--of re-injury amongst this age range. However, 23 unique pediatric patients limits this potential 
--correlation. 

select
	case 
		when extract(year from age(cp.start_date, pt.birthdate)) < 18 then '01_Pediatric'
		when extract(year from age(cp.start_date, pt.birthdate)) < 40 then '02_Young Adult'
		when extract(year from age(cp.start_date, pt.birthdate)) < 65 then '03_Middle-Aged'
		else '04_Older Adult'
	end as age_band,
	count(distinct pt.id) as unique_patients,
	count(*) as pt_episodes,
	round(1.0 * count(*) / count(distinct pt.id), 1) as avg_episodes_per_pt
from 
	patients pt
	inner join careplans cp
	on pt.id = cp.patient
where cp.code = '773513001'
group by age_band
order by age_band;
	
	