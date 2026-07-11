--File: 04_high_utilizers.sql
--Question: Identify patients that are high utilizers of physical therapy services. These should be pateints who
--have had 3 or more physical therapy episodes. Find these patients current age and the number of years they 
--have been seen for physical therapy. 
--Demonstrates: extract year from age, min/max, round, inner join, having, order by 
--Findings: This query showed that over 50 pateients were identified as high utilizers.The majority of high
--utilizers of physical therapy were of advanced age. Three patients had been seen for 6 different episodes of 
--physical therapy. The longest duration from first episode to last was 9.5 years.

select 
	pt.id as patient_id,
	pt.gender,
	extract(year from age(current_date, pt.birthdate)) as current_age,
	count(*) as pt_episode_count,
	min(cp.start_date) as first_pt_date,
	max(cp.start_date) as last_pt_date,
	round(1.0 * (max(cp.start_date) - min(cp.start_date)) / 365, 1) as years_in_pt
from 
	patients pt
	inner join careplans cp
	on pt.id = cp.patient
where cp.code = '773513001'
group by pt.id, pt.gender, pt.birthdate
having count(*) >= 3
order by pt_episode_count desc, years_in_pt desc;